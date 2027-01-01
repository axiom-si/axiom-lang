Imports System.IO
Imports System.Text
Imports Axiom.CodeGen.Annotations
Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Project
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen

    ''' <summary>
    ''' AXIOM -&gt; LLVM IR object model -&gt; IR text -&gt; native x64 executable pipeline.
    ''' Uses the LLVM wrapper in VisualStudio.NET5.vbproj (IRModule, IRFunction,
    ''' IR instructions, LLVMCompiler and the LLVM-C.dll / clang toolchain).
    ''' </summary>
    Public NotInheritable Class AxiomLLVMCompiler

        ''' <summary>Parse AXIOM source and lower the AST to the managed LLVM IR object model.</summary>
        Public Shared Function EmitIR(source As String, fileName As String, Optional moduleName As String = "axiom_module",
                                      Optional defineSymbols As IEnumerable(Of String) = Nothing,
                                      Optional targetTriple As String = Nothing) As AxiomIrResult
            Return EmitIR(New AxiomSourceUnit() {New AxiomSourceUnit(fileName, source)}, fileName, moduleName,
                          AxiomModuleKind.Executable, Nothing, Nothing, defineSymbols, Nothing, Nothing, targetTriple)
        End Function

        ''' <summary>
        ''' Parse multiple AXIOM source files into one program and lower them to one LLVM IR module.
        ''' In library mode all top-level defn functions (or the export filter) are exported with C ABI.
        ''' </summary>
        Public Shared Function EmitIR(units As IEnumerable(Of AxiomSourceUnit), fallbackFileName As String, Optional moduleName As String = "axiom_module",
                                      Optional moduleKind As AxiomModuleKind = AxiomModuleKind.Executable,
                                      Optional exportNames As IEnumerable(Of String) = Nothing,
                                      Optional externalFunctions As IEnumerable(Of AxiomExternalFunction) = Nothing,
                                      Optional defineSymbols As IEnumerable(Of String) = Nothing,
                                      Optional resources As IEnumerable(Of AxiomProjectResource) = Nothing,
                                      Optional externalRecords As IEnumerable(Of AxiomExternalRecord) = Nothing,
                                      Optional targetTriple As String = Nothing) As AxiomIrResult
            Dim unitList = If(units, Enumerable.Empty(Of AxiomSourceUnit)()).ToList()
            If unitList.Count = 0 Then
                Dim pos As New SourcePosition(1, 1, 0)
                Dim diag As New AxiomDiagnostic(fallbackFileName, DiagnosticCodes.IRCompileFailure, "error", New SourceSpan(pos, pos),
                                                 "no AXIOM source files were supplied to the LLVM backend", "add at least one .axm source file")
                Return New AxiomIrResult(False, Nothing, New List(Of AxiomDiagnostic)() From {diag}, Nothing, Nothing)
            End If

            Dim parsedUnits As New List(Of KeyValuePair(Of String, ProgramNode))()
            Dim parseDiagnostics As New List(Of AxiomDiagnostic)()
            Dim parseFailed As Boolean = False
            For Each unit In unitList
                Dim fileName = If(String.IsNullOrWhiteSpace(unit.FileName), fallbackFileName, unit.FileName)
                Dim parsed = AxiomParser.Parse(unit.SourceText, fileName)
                If parsed.HasErrors Then parseFailed = True
                parseDiagnostics.AddRange(parsed.Diagnostics)
                parsedUnits.Add(New KeyValuePair(Of String, ProgramNode)(fileName, parsed.Program))
            Next

            Dim firstProgram = parsedUnits(0).Value
            Dim firstFile = parsedUnits(0).Key
            Dim annotationBag As New DiagnosticBag(firstFile)
            Dim annotations = AnnotationCollector.Collect(parsedUnits)
            If AnnotationRewriter.Process(parsedUnits, defineSymbols, annotationBag) Then
                parseDiagnostics.AddRange(annotationBag.Items)
            Else
                parseFailed = True
                parseDiagnostics.AddRange(annotationBag.Items)
            End If

            ' Compile-time validation of self-verification annotations ([@invariant], [@shape], ...).
            Dim verifierBag As New DiagnosticBag(firstFile)
            CodeGen.Verification.AnnotationVerifier.Validate(parsedUnits, verifierBag)
            parseDiagnostics.AddRange(verifierBag.Items)
            If verifierBag.HasErrors Then parseFailed = True

            If parseFailed Then
                Return New AxiomIrResult(False, firstProgram, parseDiagnostics, Nothing, Nothing, Nothing, annotations)
            End If

            Dim bag As New DiagnosticBag(firstFile)
            Try
                Dim generator As New LlvmIRGenerator(parsedUnits, bag, moduleName, moduleKind, exportNames, externalFunctions, resources, externalRecords, targetTriple)
                Dim irModule = generator.Generate()
                Dim irText = "; AXIOM annotations: " & AnnotationCollector.ManifestJson(annotations) & vbLf & irModule.ToString()
                Return New AxiomIrResult(True, firstProgram, Combine(parseDiagnostics, bag.Items), irModule, irText, generator.ExportedFunctions, annotations)
            Catch ex As AxiomCompileException
                Dim fileForDiag = If(String.IsNullOrWhiteSpace(ex.FileName), firstFile, ex.FileName)
                Dim exBag As New DiagnosticBag(fileForDiag)
                exBag.AddError(ex.Code, ex.Span, ex.Message, ex.Hint)
                Return New AxiomIrResult(False, firstProgram, Combine(parseDiagnostics, exBag.Items), Nothing, Nothing, Nothing, annotations)
            Catch ex As Exception
                bag.AddError(DiagnosticCodes.IRCompileFailure, DummySpan(), "LLVM IR generation failed: " & ex.Message,
                             "this is an internal LLVM backend error; inspect --ast output and report the unsupported construct")
                Return New AxiomIrResult(False, firstProgram, Combine(parseDiagnostics, bag.Items), Nothing, Nothing, Nothing, annotations)
            End Try
        End Function

        ''' <summary>
        ''' Run the conservative --safe trap-elimination analysis on one AXIOM source file.
        ''' Returns the diagnostics produced by parsing, type inference and the safety proof;
        ''' an empty list means the program passed --safe.
        ''' </summary>
        Public Shared Function CheckSafe(source As String, fileName As String) As IReadOnlyList(Of AxiomDiagnostic)
            Dim diagnostics As New List(Of AxiomDiagnostic)()
            Dim parsed = AxiomParser.Parse(source, fileName)
            diagnostics.AddRange(parsed.Diagnostics)
            If parsed.HasErrors Then Return diagnostics
            Dim units As New List(Of KeyValuePair(Of String, ProgramNode)) From {
                New KeyValuePair(Of String, ProgramNode)(fileName, parsed.Program)
            }
            Try
                Dim bag As New DiagnosticBag(fileName)
                Dim generator As New LlvmIRGenerator(units, bag, "axiom_module", AxiomModuleKind.Executable, Nothing, Nothing, Nothing, Nothing, Nothing)
                Dim safeDiags = generator.RunSafeCheck()
                diagnostics.AddRange(bag.Items)
                diagnostics.AddRange(safeDiags)
            Catch ex As AxiomCompileException
                Dim exBag As New DiagnosticBag(If(String.IsNullOrWhiteSpace(ex.FileName), fileName, ex.FileName))
                exBag.AddError(ex.Code, ex.Span, ex.Message, ex.Hint)
                diagnostics.AddRange(exBag.Items)
            Catch ex As Exception
                Dim pos As New SourcePosition(1, 1, 0)
                diagnostics.Add(New AxiomDiagnostic(fileName, DiagnosticCodes.SafeUnprovenTrap, "error",
                                                    New SourceSpan(pos, pos), "safe analysis failed: " & ex.Message,
                                                    "fix compile errors first with --ir"))
            End Try
            Return diagnostics
        End Function

        ''' <summary>
        ''' Parse AXIOM source, generate IR objects and textual IR, save the .ll file, then
        ''' compile/link it to a native x86-64 executable through the LLVM toolchain.
        ''' </summary>
        ''' <param name="source">AXIOM source text.</param>
        ''' <param name="fileName">Source file name/path used in diagnostics and source_filename.</param>
        ''' <param name="outputFile">Destination executable path (.exe on Windows, no extension on Linux).</param>
        ''' <param name="irFile">Optional destination .ll path; defaults to the output path with .ll extension.</param>
        ''' <param name="llvmBinDir">Optional LLVM bin directory override (LLVM-C.dll/clang.exe on Windows, clang on Linux).</param>
        Public Shared Function CompileToExecutable(source As String, fileName As String, outputFile As String,
                                                   Optional irFile As String = Nothing,
                                                   Optional llvmBinDir As String = Nothing,
                                                   Optional defineSymbols As IEnumerable(Of String) = Nothing) As AxiomBuildResult
            Return CompileToExecutable(New AxiomSourceUnit() {New AxiomSourceUnit(fileName, source)},
                                       fileName, outputFile, irFile, llvmBinDir, defineSymbols)
        End Function

        ''' <summary>Compiles multiple AXIOM source units into one native x64 executable.</summary>
        Public Shared Function CompileToExecutable(units As IEnumerable(Of AxiomSourceUnit), fallbackFileName As String,
                                                   outputFile As String, Optional irFile As String = Nothing,
                                                   Optional llvmBinDir As String = Nothing,
                                                   Optional defineSymbols As IEnumerable(Of String) = Nothing,
                                                   Optional resources As IEnumerable(Of AxiomProjectResource) = Nothing) As AxiomBuildResult
            Dim unitList = If(units, Enumerable.Empty(Of AxiomSourceUnit)()).ToList()
            Dim fileForPaths = If(String.IsNullOrWhiteSpace(fallbackFileName), "axiom_program", fallbackFileName)
            If String.IsNullOrWhiteSpace(outputFile) Then
                outputFile = PlatformTarget.DefaultExecutablePath(fileForPaths)
            Else
                outputFile = Path.GetFullPath(outputFile)
            End If
            If String.IsNullOrWhiteSpace(irFile) Then
                irFile = Path.ChangeExtension(outputFile, ".ll")
            Else
                irFile = Path.GetFullPath(irFile)
            End If

            Dim targetTriple = PlatformTarget.ResolveTargetTriple(Nothing)
            Dim moduleName = Path.GetFileNameWithoutExtension(fileForPaths)
            If String.IsNullOrWhiteSpace(moduleName) Then moduleName = "axiom_program"
            Dim irResult = EmitIR(unitList, fileForPaths, moduleName, AxiomModuleKind.Executable, Nothing, Nothing, defineSymbols, resources, Nothing, targetTriple)
            If Not irResult.Success Then
                Return New AxiomBuildResult(irResult, False, outputFile, irFile, irResult.Diagnostics, -1, "IR generation failed")
            End If

            Try
                EnsureParentDirectory(irFile)
                File.WriteAllText(irFile, irResult.IRText, New UTF8Encoding(False))
            Catch ex As Exception
                Dim diags = AppendDiagnostic(irResult.Diagnostics, fileForPaths, DiagnosticCodes.LLVMCompileFailure,
                                             "unable to write LLVM IR file '" & irFile & "': " & ex.Message,
                                             "check the output path and write permissions")
                Return New AxiomBuildResult(irResult, False, outputFile, irFile, diags, -1, ex.Message)
            End Try

            Try
                EnsureParentDirectory(outputFile)
                Dim binDir = NativeToolchain.ResolveBinDir(llvmBinDir)
                Dim platformHint = If(PlatformTarget.IsWindows,
                                      "verify that LLVM-C.dll and clang.exe in " & binDir & " match the process architecture",
                                      "verify that clang (and llvm-ar) are installed in " & binDir & " or PATH")

                Dim objectFile = Path.ChangeExtension(outputFile, PlatformTarget.ObjectExtension())
                Dim objError As String = Nothing
                If Not NativeToolchain.CompileIrToObject(irFile, objectFile, targetTriple, binDir, 120000, objError) Then
                    Dim detailObj = If(String.IsNullOrWhiteSpace(objError), "LLVM object emission failed without diagnostics", objError.Trim())
                    Dim failedObjDiags = AppendDiagnostic(irResult.Diagnostics, fileForPaths, DiagnosticCodes.LLVMCompileFailure,
                                                          "LLVM object emission failed: " & detailObj,
                                                          platformHint)
                    Return New AxiomBuildResult(irResult, False, outputFile, irFile, failedObjDiags, -1, detailObj)
                End If

                Dim rtError As String = Nothing
                Dim runtimeObject = AxiomRuntime.EnsureRuntimeObject(binDir, 120000, rtError, targetTriple)
                If runtimeObject Is Nothing Then
                    Dim rtDiags = AppendDiagnostic(irResult.Diagnostics, fileForPaths, DiagnosticCodes.LLVMCompileFailure,
                                                   rtError, "verify that clang can compile the embedded AXIOM standard-library runtime")
                    Return New AxiomBuildResult(irResult, False, outputFile, irFile, rtDiags, -1, If(rtError, "runtime compile failed"))
                End If

                Dim linkError As String = Nothing
                If NativeToolchain.LinkExecutable(objectFile, runtimeObject, Nothing, outputFile, targetTriple, binDir, 120000, linkError) Then
                    Return New AxiomBuildResult(irResult, True, outputFile, irFile, irResult.Diagnostics, 0, String.Empty)
                End If

                Dim detail = If(String.IsNullOrWhiteSpace(linkError), "LLVM compilation failed without diagnostics", linkError.Trim())
                Dim failedDiags = AppendDiagnostic(irResult.Diagnostics, fileForPaths, DiagnosticCodes.LLVMCompileFailure,
                                                   "LLVM compilation/link failed: " & detail,
                                                   platformHint)
                Return New AxiomBuildResult(irResult, False, outputFile, irFile, failedDiags, -1, detail)
            Catch ex As Exception
                Dim diags = AppendDiagnostic(irResult.Diagnostics, fileForPaths, DiagnosticCodes.LLVMCompileFailure,
                                             "LLVM compilation failed: " & ex.Message,
                                             "set LLVM_BIN_DIR or llvmBinDir to a matching x64 LLVM installation")
                Return New AxiomBuildResult(irResult, False, outputFile, irFile, diags, -1, ex.Message)
            End Try
        End Function

        ''' <summary>Optional LLVM bin directory used by the default compiler pipeline.</summary>
        Public Shared ReadOnly Property DefaultLlvmBinDir As String
            Get
                Return NativeToolchain.ResolveBinDir()
            End Get
        End Property

        Private Shared Function Combine(parseDiagnostics As IEnumerable(Of AxiomDiagnostic), irDiagnostics As IEnumerable(Of AxiomDiagnostic)) As IReadOnlyList(Of AxiomDiagnostic)
            Dim list As New List(Of AxiomDiagnostic)()
            If parseDiagnostics IsNot Nothing Then list.AddRange(parseDiagnostics)
            If irDiagnostics IsNot Nothing Then list.AddRange(irDiagnostics)
            Return list
        End Function

        Private Shared Function AppendDiagnostic(source As IEnumerable(Of AxiomDiagnostic), fileName As String, code As String, message As String, hint As String) As IReadOnlyList(Of AxiomDiagnostic)
            Dim list As New List(Of AxiomDiagnostic)()
            If source IsNot Nothing Then list.AddRange(source)
            list.Add(New AxiomDiagnostic(fileName, code, "error", DummySpan(), message, hint))
            Return list
        End Function

        Private Shared Function DummySpan() As SourceSpan
            Dim pos As New SourcePosition(1, 1, 0)
            Return New SourceSpan(pos, pos)
        End Function

        Private Shared Sub EnsureParentDirectory(filePath As String)
            Dim dir = Path.GetDirectoryName(Path.GetFullPath(filePath))
            If Not String.IsNullOrEmpty(dir) AndAlso Not Directory.Exists(dir) Then
                Directory.CreateDirectory(dir)
            End If
        End Sub

    End Class

End Namespace
