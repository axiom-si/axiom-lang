Imports System.IO
Imports System.Text
Imports Axiom.CodeGen
Imports Axiom.CodeGen.Annotations
Imports Axiom.CodeGen.MarshalInterop
Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM
Imports Microsoft.VisualBasic.CommandLine.InteropService.Pipeline

Namespace Project.Compiler

    ''' <summary>
    ''' Compiles an AXIOM project file (*.axproj):
    ''' discover *.axm sources -> parse/AST/IR objects -> LLVM IR text -> COFF object ->
    ''' static library (.lib) + native DLL for P/Invoke + generated VB.NET interop module,
    ''' or a static AXIOM library (.lib only) that other AXIOM projects can reference.
    ''' </summary>
    Public NotInheritable Class AxiomProjectCompiler

        Public Shared Function CompileProject(projectFile As String, Optional defineSymbols As IEnumerable(Of String) = Nothing) As AxiomProjectBuildResult
            Return CompileProjectCore(projectFile, New HashSet(Of String)(StringComparer.OrdinalIgnoreCase), defineSymbols)
        End Function

        Private Shared Function CompileProjectCore(projectFile As String, stack As HashSet(Of String), defineSymbols As IEnumerable(Of String)) As AxiomProjectBuildResult
            Dim loadResult = AxiomProjectLoader.LoadProject(projectFile)
            If Not loadResult.Success Then
                Return New AxiomProjectBuildResult With {
                    .Project = loadResult.Project,
                    .Diagnostics = loadResult.Diagnostics,
                    .Success = False,
                    .ExportedFunctions = New List(Of AxiomApiFunction)()
                }
            End If

            Dim project = loadResult.Project
            Dim allDiags As New List(Of AxiomDiagnostic)()
            allDiags.AddRange(loadResult.Diagnostics)

            Dim projectKey = Path.GetFullPath(project.ProjectFile)
            If stack.Contains(projectKey) Then
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectMetadataInvalid,
                                      "cyclic axproj reference detected: " & project.ProjectFile,
                                      "remove the circular 'references' entry between AXIOM projects"))
                Return Failure(project, allDiags, Nothing, Nothing)
            End If
            stack.Add(projectKey)
            Try
                Return CompileProjectInner(project, stack, allDiags, defineSymbols)
            Finally
                stack.Remove(projectKey)
            End Try
        End Function

        Private Shared Function CompileProjectInner(project As AxiomProject, stack As HashSet(Of String), allDiags As List(Of AxiomDiagnostic),
                                                    defineSymbols As IEnumerable(Of String)) As AxiomProjectBuildResult
            If Not PlatformTarget.IsValidTargetTriple(project.TargetTriple) Then
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectMetadataInvalid,
                                      "targetTriple '" & project.TargetTriple & "' is not supported by the current LLVM backend",
                                      "use ""x86_64-pc-windows-msvc"" or ""x86_64-unknown-linux-gnu"" (builds are emitted for the current host OS)"))
                Return Failure(project, allDiags, Nothing, Nothing)
            End If
            Dim targetTriple = PlatformTarget.ResolveTargetTriple(project.TargetTriple)

            Dim sourceBag As New DiagnosticBag(project.ProjectFile)
            Dim sourceFiles = AxiomProjectLoader.DiscoverSources(project, sourceBag)
            If sourceBag.HasErrors OrElse sourceFiles.Count = 0 Then
                allDiags.AddRange(sourceBag.Items)
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), Nothing)
            End If

            Dim units As New List(Of AxiomSourceUnit)()
            For Each sf In sourceFiles
                Try
                    Dim text = File.ReadAllText(sf.FullPath, Encoding.UTF8)
                    units.Add(New AxiomSourceUnit(sf.RelativePath, text))
                Catch ex As Exception
                    allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectIoFailure,
                                          "unable to read source file '" & sf.RelativePath & "': " & ex.Message,
                                          "check file permissions and encoding"))
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), Nothing)
                End Try
            Next

            ' Resolve referenced static AXIOM libraries (build on demand + collect exported signatures).
            Dim referenceLibraries As New List(Of String)()
            Dim externalFunctions As New List(Of AxiomExternalFunction)()
            Dim externalNames As New HashSet(Of String)(StringComparer.Ordinal)
            Dim externalRecords As New List(Of AxiomExternalRecord)()
            Dim externalRecordNames As New HashSet(Of String)(StringComparer.Ordinal)
            Dim visitedRefs As New HashSet(Of String)(StringComparer.OrdinalIgnoreCase)
            For Each refEntry In project.References
                Dim refFull As String
                Try
                    refFull = project.ResolveProjectPath(refEntry)
                Catch ex As Exception
                    allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectMetadataInvalid,
                                          "invalid reference path '" & refEntry & "': " & ex.Message,
                                          "use a path relative to the .axproj file, e.g. ""../../bcl/src/Csv/Csv.axproj"""))
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), Nothing)
                End Try
                Dim refLoad = AxiomProjectLoader.LoadProject(refFull)
                If Not refLoad.Success Then
                    allDiags.AddRange(refLoad.Diagnostics)
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), Nothing)
                End If
                Dim refProject = refLoad.Project
                If Not refProject.IsStaticLibrary Then
                    allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectMetadataInvalid,
                                          "referenced project '" & refFull & "' is not a static AXIOM library",
                                          "referenced projects must declare ""outputType"": ""staticLibrary"" (AXIOM-only static .lib)"))
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), Nothing)
                End If

                Dim refBuild = EnsureReferenceBuilt(refProject, stack, allDiags, defineSymbols)
                If refBuild Is Nothing OrElse Not refBuild.Success Then
                    If refBuild IsNot Nothing AndAlso refBuild.Diagnostics IsNot Nothing Then
                        For Each d In refBuild.Diagnostics
                            If Not allDiags.Contains(d) Then allDiags.Add(d)
                        Next
                    End If
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), Nothing)
                End If
                referenceLibraries.Add(Path.Combine(refProject.ResolveOutputDirectory(), PlatformTarget.StaticLibraryFileName(refProject.OutputName)))
                If visitedRefs.Add(Path.GetFullPath(refFull)) Then
                    If Not CollectReferenceFunctions(refProject, externalFunctions, externalNames, externalRecords, externalRecordNames, allDiags, visitedRefs, True) Then
                        Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), Nothing)
                    End If
                End If
            Next

            Dim exportsFilter As IEnumerable(Of String) = Nothing
            If project.Exports.Count > 0 AndAlso Not project.IsExecutable Then exportsFilter = project.Exports
            Dim moduleKind = If(project.IsExecutable, AxiomModuleKind.Executable,
                                If(project.IsStaticLibrary, AxiomModuleKind.StaticLibrary, AxiomModuleKind.Library))
            Dim irResult = AxiomLLVMCompiler.EmitIR(units, sourceFiles(0).RelativePath, project.Name, moduleKind, exportsFilter, externalFunctions, defineSymbols, project.Resources, externalRecords, targetTriple)
            If irResult IsNot Nothing AndAlso irResult.Diagnostics IsNot Nothing Then allDiags.AddRange(irResult.Diagnostics)
            If Not irResult.Success Then
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult)
            End If

            Dim outDir As String
            Try
                outDir = project.ResolveOutputDirectory()
                Directory.CreateDirectory(outDir)
            Catch ex As Exception
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectIoFailure,
                                      "unable to create output directory: " & ex.Message, "check the outputDirectory path and permissions"))
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult)
            End Try

            Dim baseName = project.OutputName
            Dim irFile = Path.Combine(outDir, baseName & ".ll")
            Dim objFile = Path.Combine(outDir, baseName & PlatformTarget.ObjectExtension())
            Dim libFile = Path.Combine(outDir, PlatformTarget.StaticLibraryFileName(baseName))
            Dim dllFile = Path.Combine(outDir, PlatformTarget.SharedLibraryFileName(baseName))
            Dim exeFile = Path.Combine(outDir, PlatformTarget.ExecutableFileName(baseName))
            Dim interopFile As String = Nothing
            If project.GenerateInterop AndAlso Not project.IsStaticLibrary AndAlso Not project.IsExecutable Then interopFile = project.ResolveInteropFile()
            Dim headerFile As String = Nothing
            If project.GenerateHeader AndAlso project.IsLibrary Then headerFile = project.ResolveHeaderFile()

            Dim annotationManifestFile = Path.Combine(outDir, baseName & ".annotations.json")
            Try
                File.WriteAllText(irFile, irResult.IRText, New UTF8Encoding(False))
                File.WriteAllText(annotationManifestFile, AnnotationCollector.ManifestJson(irResult.Annotations), New UTF8Encoding(False))
            Catch ex As Exception
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectIoFailure,
                                      "unable to write LLVM IR file '" & irFile & "': " & ex.Message, "check the output path and permissions"))
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, dllFile, interopFile)
            End Try

            Dim llvmBinDir As String
            If String.IsNullOrWhiteSpace(project.LlvmBinDir) Then
                llvmBinDir = NativeToolchain.ResolveBinDir()
            Else
                llvmBinDir = project.ResolveProjectPath(project.LlvmBinDir)
            End If
            Dim timeoutMs As Integer = 120000
            Dim platformHint = If(PlatformTarget.IsWindows,
                                  "verify LLVM-C.dll/clang in " & llvmBinDir & " and the generated IR",
                                  "verify that clang and llvm-ar are installed in " & llvmBinDir & " or PATH and inspect the generated IR")

            ' 1) Emit the native object (COFF on Windows via LLVM-C.dll, ELF on Linux via clang).
            Dim objError As String = Nothing
            If Not NativeToolchain.CompileIrToObject(irFile, objFile, targetTriple, llvmBinDir, timeoutMs, objError) Then
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.LLVMCompileFailure,
                                      "LLVM object emission failed: " & If(objError, "unknown LLVM error"),
                                      platformHint))
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, dllFile, interopFile, -1, If(objError, ""))
            End If

            Dim runtimeError As String = Nothing
            Dim runtimeObject = AxiomRuntime.EnsureRuntimeObject(llvmBinDir, timeoutMs, runtimeError, targetTriple)
            If runtimeObject Is Nothing Then
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.LLVMCompileFailure,
                                      If(runtimeError, "AXIOM runtime compile failed"),
                                      "verify that clang can compile the embedded AXIOM standard-library runtime"))
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, dllFile, interopFile)
            End If

            If project.IsExecutable Then
                ' 2e) Executable AXIOM program: link the object + runtime object (and referenced static AXIOM libraries) into a native executable.
                Dim exeError As String = Nothing
                If Not NativeToolchain.LinkExecutable(objFile, runtimeObject, referenceLibraries, exeFile, targetTriple, llvmBinDir, timeoutMs, exeError) Then
                    Dim detail = If(exeError, "executable link failed")
                    allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.LLVMCompileFailure,
                                          "executable link failed: " & detail.Trim(),
                                          If(PlatformTarget.IsWindows,
                                             "verify clang/lld-link and the MSVC CRT are available in " & llvmBinDir,
                                             "verify clang and the C runtime libraries are available in " & llvmBinDir)))
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, String.Empty, String.Empty, Nothing, -1, detail, exeFile)
                End If
                Return New AxiomProjectBuildResult With {
                    .Project = project,
                    .SourceFiles = sourceFiles.Select(Function(s) s.RelativePath).ToList().AsReadOnly(),
                    .IrResult = irResult,
                    .Diagnostics = allDiags.AsReadOnly(),
                    .Success = True,
                    .OutputDirectory = outDir,
                    .IrFile = irFile,
                    .ObjectFile = objFile,
                    .StaticLibraryFile = String.Empty,
                    .DllFile = String.Empty,
                    .ExecutableFile = exeFile,
                    .InteropFile = String.Empty,
                    .HeaderFile = String.Empty,
                    .AnnotationManifestFile = annotationManifestFile,
                    .ExportedFunctions = irResult.ExportedFunctions,
                    .LlvmExitCode = 0,
                    .LlvmErrorText = String.Empty
                }
            End If

            If project.IsStaticLibrary Then
                ' 2s) AXIOM static library: only the native static archive is produced; no shared library and no VB interop.
                Dim libErrorS As String = Nothing
                Dim archiveInputs As New List(Of String) From {objFile, runtimeObject}
                If Not NativeToolchain.ArchiveStaticLibrary(libFile, archiveInputs, referenceLibraries, llvmBinDir, timeoutMs, libErrorS) Then
                    Dim detailS = If(libErrorS, "static library creation failed")
                    allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.LLVMCompileFailure,
                                          "static library creation failed: " & detailS.Trim(),
                                          "check that the archive tool can write '" & libFile & "'"))
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, Nothing, Nothing, -1, detailS)
                End If
                If headerFile IsNot Nothing Then
                    Dim headerError As String = Nothing
                    If Not TryWriteHeader(project, irResult.ExportedFunctions, headerFile, headerError) Then
                        allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectIoFailure,
                                              "unable to write C/C++ header '" & headerFile & "': " & headerError,
                                              "check the headerFile setting and output directory permissions"))
                        Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, String.Empty, String.Empty)
                    End If
                End If
                Return New AxiomProjectBuildResult With {
                    .Project = project,
                    .SourceFiles = sourceFiles.Select(Function(s) s.RelativePath).ToList().AsReadOnly(),
                    .IrResult = irResult,
                    .Diagnostics = allDiags.AsReadOnly(),
                    .Success = True,
                    .OutputDirectory = outDir,
                    .IrFile = irFile,
                    .ObjectFile = objFile,
                    .StaticLibraryFile = libFile,
                    .DllFile = String.Empty,
                    .InteropFile = String.Empty,
                    .HeaderFile = If(headerFile, String.Empty),
                    .AnnotationManifestFile = annotationManifestFile,
                    .ExportedFunctions = irResult.ExportedFunctions,
                    .LlvmExitCode = 0,
                    .LlvmErrorText = String.Empty
                }
            End If

            ' 2) Link the native shared library from the object using clang -shared (dllexport on Windows, default ELF visibility on Linux).
            Dim dllError As String = Nothing
            If Not NativeToolchain.LinkSharedLibrary(objFile, runtimeObject, referenceLibraries, dllFile, targetTriple, llvmBinDir, timeoutMs, dllError) Then
                Dim detail = If(dllError, "DLL link failed")
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.LLVMCompileFailure,
                                      "DLL/shared library link failed: " & detail.Trim(),
                                      If(PlatformTarget.IsWindows,
                                         "verify clang/lld-link and the MSVC CRT are available in " & llvmBinDir,
                                         "verify clang and the C runtime libraries are available in " & llvmBinDir)))
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, dllFile, interopFile, -1, detail)
            End If

            ' 3) Archive the object into a static library (llvm-lib on Windows, llvm-ar/ar on Linux).
            Dim libError As String = Nothing
            Dim libInputs As New List(Of String) From {objFile, runtimeObject}
            If Not NativeToolchain.ArchiveStaticLibrary(libFile, libInputs, referenceLibraries, llvmBinDir, timeoutMs, libError) Then
                Dim detail = If(libError, "static library creation failed")
                allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.LLVMCompileFailure,
                                      "static library creation failed: " & detail.Trim(),
                                      "check that the archive tool can write '" & libFile & "'"))
                Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, dllFile, interopFile, -1, detail)
            End If

            ' 4) Generate the VB.NET marshal interop module.
            If project.GenerateInterop Then
                Try
                    Dim interopCode = VBMarshal.Generate(project, irResult.ExportedFunctions)
                    Dim interopDir = Path.GetDirectoryName(Path.GetFullPath(interopFile))
                    If Not String.IsNullOrEmpty(interopDir) AndAlso Not Directory.Exists(interopDir) Then Directory.CreateDirectory(interopDir)
                    File.WriteAllText(interopFile, interopCode, New UTF8Encoding(False))
                Catch ex As Exception
                    allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectIoFailure,
                                          "unable to write VB.NET interop module '" & interopFile & "': " & ex.Message,
                                          "check the interopFile/interopModule settings and permissions"))
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, dllFile, interopFile)
                End Try
            End If

            ' 5) Generate the C/C++ header for exported C ABI functions.
            If headerFile IsNot Nothing Then
                Dim headerError As String = Nothing
                If Not TryWriteHeader(project, irResult.ExportedFunctions, headerFile, headerError) Then
                    allDiags.Add(MakeDiag(project.ProjectFile, DiagnosticCodes.ProjectIoFailure,
                                          "unable to write C/C++ header '" & headerFile & "': " & headerError,
                                          "check the headerFile setting and output directory permissions"))
                    Return Failure(project, allDiags, sourceFiles.Select(Function(s) s.RelativePath).ToList(), irResult, outDir, irFile, objFile, libFile, dllFile, interopFile)
                End If
            End If

            Return New AxiomProjectBuildResult With {
                .Project = project,
                .SourceFiles = sourceFiles.Select(Function(s) s.RelativePath).ToList().AsReadOnly(),
                .IrResult = irResult,
                .Diagnostics = allDiags.AsReadOnly(),
                .Success = True,
                .OutputDirectory = outDir,
                .IrFile = irFile,
                .ObjectFile = objFile,
                .StaticLibraryFile = libFile,
                .DllFile = dllFile,
                .InteropFile = If(interopFile, String.Empty),
                .HeaderFile = If(headerFile, String.Empty),
                .AnnotationManifestFile = annotationManifestFile,
                .ExportedFunctions = irResult.ExportedFunctions,
                .LlvmExitCode = 0,
                .LlvmErrorText = String.Empty
            }
        End Function

        Private Shared Function TryWriteHeader(project As AxiomProject, functions As IReadOnlyList(Of AxiomApiFunction), headerFile As String, ByRef errorText As String) As Boolean
            Try
                Dim headerCode = CppHeaders.Generate(project, functions)
                Dim headerDir = Path.GetDirectoryName(Path.GetFullPath(headerFile))
                If Not String.IsNullOrEmpty(headerDir) AndAlso Not Directory.Exists(headerDir) Then Directory.CreateDirectory(headerDir)
                File.WriteAllText(headerFile, headerCode, New UTF8Encoding(False))
                Return True
            Catch ex As Exception
                errorText = ex.Message
                Return False
            End Try
        End Function

        Private Shared Function EnsureReferenceBuilt(refProject As AxiomProject, stack As HashSet(Of String), allDiags As List(Of AxiomDiagnostic),
                                                     defineSymbols As IEnumerable(Of String)) As AxiomProjectBuildResult
            Dim libFile = Path.Combine(refProject.ResolveOutputDirectory(), PlatformTarget.StaticLibraryFileName(refProject.OutputName))
            If File.Exists(libFile) AndAlso Not IsReferenceStale(refProject, libFile) Then
                Return New AxiomProjectBuildResult With {
                    .Project = refProject,
                    .Success = True,
                    .StaticLibraryFile = libFile,
                    .Diagnostics = New List(Of AxiomDiagnostic)()
                }
            End If
            Dim res = CompileProjectCore(refProject.ProjectFile, stack, defineSymbols)
            If res IsNot Nothing AndAlso res.Diagnostics IsNot Nothing Then
                For Each d In res.Diagnostics
                    If Not allDiags.Contains(d) Then allDiags.Add(d)
                Next
            End If
            Return res
        End Function

        Private Shared Function IsReferenceStale(refProject As AxiomProject, libFile As String, Optional visited As HashSet(Of String) = Nothing) As Boolean
            Try
                If visited Is Nothing Then visited = New HashSet(Of String)(StringComparer.OrdinalIgnoreCase)
                If Not visited.Add(Path.GetFullPath(refProject.ProjectFile)) Then Return False
                Dim libTime = File.GetLastWriteTimeUtc(libFile)
                If File.GetLastWriteTimeUtc(refProject.ProjectFile) > libTime Then Return True
                Dim bag As New DiagnosticBag(refProject.ProjectFile)
                Dim sources = AxiomProjectLoader.DiscoverSources(refProject, bag)
                For Each sf In sources
                    If File.GetLastWriteTimeUtc(sf.FullPath) > libTime Then Return True
                Next
                For Each resource In refProject.Resources
                    If File.GetLastWriteTimeUtc(resource.FullPath) > libTime Then Return True
                Next
                ' Referenced archives are folded into the current archive, so a changed
                ' dependency (including its embedded resources) makes this library stale.
                For Each refEntry In refProject.References
                    Dim depPath = refProject.ResolveProjectPath(refEntry)
                    Dim depLoad = AxiomProjectLoader.LoadProject(depPath)
                    If Not depLoad.Success Then Return True
                    Dim depProject = depLoad.Project
                    Dim depLib = Path.Combine(depProject.ResolveOutputDirectory(), PlatformTarget.StaticLibraryFileName(depProject.OutputName))
                    If Not File.Exists(depLib) Then Return True
                    If File.GetLastWriteTimeUtc(depLib) > libTime Then Return True
                    If IsReferenceStale(depProject, depLib, visited) Then Return True
                Next
            Catch
                Return True
            End Try
            Return False
        End Function

        Private Shared Function CollectReferenceFunctions(refProject As AxiomProject, externalFunctions As List(Of AxiomExternalFunction), externalNames As HashSet(Of String),
                                                          externalRecords As List(Of AxiomExternalRecord), externalRecordNames As HashSet(Of String),
                                                          allDiags As List(Of AxiomDiagnostic), visitedRefs As HashSet(Of String), isDirect As Boolean) As Boolean
            Dim bag As New DiagnosticBag(refProject.ProjectFile)
            Dim sources = AxiomProjectLoader.DiscoverSources(refProject, bag)
            If bag.HasErrors OrElse sources.Count = 0 Then
                allDiags.AddRange(bag.Items)
                Return False
            End If
            Dim exportFilter As HashSet(Of String) = Nothing
            If refProject.Exports.Count > 0 Then
                exportFilter = New HashSet(Of String)(refProject.Exports, StringComparer.Ordinal)
            End If
            For Each sf In sources
                Dim text As String
                Try
                    text = File.ReadAllText(sf.FullPath, Encoding.UTF8)
                Catch ex As Exception
                    allDiags.Add(MakeDiag(refProject.ProjectFile, DiagnosticCodes.ProjectIoFailure,
                                          "unable to read referenced source '" & sf.RelativePath & "': " & ex.Message, Nothing))
                    Return False
                End Try
                Dim parsed = AxiomParser.Parse(text, sf.RelativePath)
                If parsed.HasErrors Then
                    allDiags.AddRange(parsed.Diagnostics)
                    Return False
                End If
                If Not CollectReferenceDefns(parsed.Program.Forms, exportFilter, sf.RelativePath, externalFunctions, externalNames, externalRecords, externalRecordNames, allDiags) Then Return False
            Next
            ' Transitively expose exported functions of projects referenced by this library (BCL layering),
            ' so a referencing project only needs to list the top-level BCL project.
            For Each depEntry In refProject.References
                Dim depFull As String
                Try
                    depFull = refProject.ResolveProjectPath(depEntry)
                Catch ex As Exception
                    allDiags.Add(MakeDiag(refProject.ProjectFile, DiagnosticCodes.ProjectMetadataInvalid,
                                          "invalid transitive reference '" & depEntry & "' in '" & refProject.Name & "': " & ex.Message, Nothing))
                    Return False
                End Try
                Dim depKey = Path.GetFullPath(depFull)
                If Not visitedRefs.Add(depKey) Then Continue For
                Dim depLoad = AxiomProjectLoader.LoadProject(depFull)
                If Not depLoad.Success Then
                    allDiags.AddRange(depLoad.Diagnostics)
                    Return False
                End If
                If Not CollectReferenceFunctions(depLoad.Project, externalFunctions, externalNames, externalRecords, externalRecordNames, allDiags, visitedRefs, False) Then Return False
            Next
            Return True
        End Function

        Private Shared Function CollectReferenceDefns(forms As IEnumerable(Of AstNode), exportFilter As HashSet(Of String), sourceFile As String,
                                                      externalFunctions As List(Of AxiomExternalFunction), externalNames As HashSet(Of String),
                                                      externalRecords As List(Of AxiomExternalRecord), externalRecordNames As HashSet(Of String),
                                                      allDiags As List(Of AxiomDiagnostic)) As Boolean
            For Each form In forms
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then
                    If Not CollectReferenceDefns(modDecl.Forms, exportFilter, sourceFile, externalFunctions, externalNames, externalRecords, externalRecordNames, allDiags) Then Return False
                    Continue For
                End If
                Dim recDecl = TryCast(form, RecordDeclaration)
                If recDecl IsNot Nothing Then
                    If externalRecordNames.Add(recDecl.Name) Then
                        externalRecords.Add(New AxiomExternalRecord(recDecl.Name, sourceFile, recDecl))
                    End If
                    Continue For
                End If
                Dim defn = TryCast(form, DefnDeclaration)
                If defn Is Nothing Then Continue For
                If exportFilter IsNot Nothing AndAlso Not exportFilter.Contains(defn.Name) Then Continue For
                If Not externalNames.Add(defn.Name) Then
                    allDiags.Add(MakeDiag(sourceFile, DiagnosticCodes.ProjectMetadataInvalid,
                                          "duplicate referenced function '" & defn.Name & "'",
                                          "referenced AXIOM libraries must export distinct function names"))
                    Return False
                End If
                externalFunctions.Add(New AxiomExternalFunction(defn.Name, sourceFile, defn))
            Next
            Return True
        End Function

        Private Shared Function Failure(project As AxiomProject, diags As List(Of AxiomDiagnostic), sourceFiles As IReadOnlyList(Of String),
                                        irResult As AxiomIrResult, Optional outDir As String = Nothing, Optional irFile As String = Nothing,
                                        Optional objFile As String = Nothing, Optional libFile As String = Nothing, Optional dllFile As String = Nothing,
                                        Optional interopFile As String = Nothing, Optional llvmExitCode As Integer = -1, Optional llvmError As String = "", Optional executableFile As String = Nothing) As AxiomProjectBuildResult
            Dim exported As IReadOnlyList(Of AxiomApiFunction) = If(irResult IsNot Nothing AndAlso irResult.ExportedFunctions IsNot Nothing,
                                                                  irResult.ExportedFunctions, CType(New List(Of AxiomApiFunction)(), IReadOnlyList(Of AxiomApiFunction)))
            Return New AxiomProjectBuildResult With {
                .Project = project,
                .SourceFiles = If(sourceFiles, New List(Of String)()),
                .IrResult = irResult,
                .Diagnostics = diags.AsReadOnly(),
                .Success = False,
                .OutputDirectory = outDir,
                .IrFile = irFile,
                .ObjectFile = objFile,
                .StaticLibraryFile = libFile,
                .DllFile = dllFile,
                .ExecutableFile = If(executableFile, String.Empty),
                .InteropFile = interopFile,
                .ExportedFunctions = exported,
                .LlvmExitCode = llvmExitCode,
                .LlvmErrorText = If(llvmError, String.Empty)
            }
        End Function

        Private Shared Function MakeDiag(fileName As String, code As String, message As String, hint As String) As AxiomDiagnostic
            Dim pos As New SourcePosition(1, 1, 0)
            Return New AxiomDiagnostic(fileName, code, "error", New SourceSpan(pos, pos), message, hint)
        End Function

        Private Shared Function ToolFailureText(tool As LLVMToolResult) As String
            Return NativeToolchain.FailureTextOf(tool)
        End Function
    End Class

End Namespace
