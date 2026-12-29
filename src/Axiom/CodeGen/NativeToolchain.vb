Imports System.Diagnostics
Imports System.IO
Imports System.Linq
Imports System.Text
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM

Namespace CodeGen

    ''' <summary>Result of running an external toolchain process.</summary>
    Friend NotInheritable Class ToolRunResult
        Public Property Success As Boolean
        Public Property ExitCode As Integer = -1
        Public Property StdOut As String = String.Empty
        Public Property StdErr As String = String.Empty
        Public Property ErrorMessage As String = String.Empty

        Public Function FailureText() As String
            Dim detail = If(String.IsNullOrWhiteSpace(ErrorMessage), StdErr, ErrorMessage)
            If String.IsNullOrWhiteSpace(detail) Then detail = StdOut
            If String.IsNullOrWhiteSpace(detail) Then detail = "exit code " & ExitCode.ToString()
            Return detail.Trim()
        End Function
    End Class

    ''' <summary>
    ''' Native x64 LLVM toolchain driver. On Windows this delegates IR object emission to the
    ''' LLVM-C.dll wrapper (LLVMCompiler); on Linux it invokes clang directly, and uses
    ''' llvm-ar/ar with an MRI script to build static archives.
    ''' </summary>
    Friend NotInheritable Class NativeToolchain

        ''' <summary>Resolve the directory containing clang/llvm tools for this host.</summary>
        Public Shared Function ResolveBinDir(Optional explicitDir As String = Nothing) As String
            If Not String.IsNullOrWhiteSpace(explicitDir) AndAlso Directory.Exists(explicitDir) Then
                Return Path.GetFullPath(explicitDir)
            End If

            Dim envDir = Environment.GetEnvironmentVariable("LLVM_BIN_DIR")
            If Not String.IsNullOrWhiteSpace(envDir) AndAlso Directory.Exists(envDir) Then
                Return Path.GetFullPath(envDir)
            End If

            Dim homeDir = Environment.GetEnvironmentVariable("LLVM_HOME")
            If Not String.IsNullOrWhiteSpace(homeDir) Then
                Dim candidate = Path.Combine(homeDir, "bin")
                If Directory.Exists(candidate) Then Return Path.GetFullPath(candidate)
            End If

            If PlatformTarget.IsWindows Then
                Return LLVMConfig.ResolveBinDir()
            End If

            Dim clangOnPath = FindTool("clang", Nothing)
            If clangOnPath IsNot Nothing Then Return Path.GetDirectoryName(clangOnPath)

            For Each root In {"/usr/bin", "/usr/local/bin", "/usr/lib/llvm/bin", "/opt/llvm/bin"}
                If File.Exists(Path.Combine(root, "clang")) Then Return root
            Next

            Try
                If Directory.Exists("/usr/lib") Then
                    For Each llvmDir In Directory.GetDirectories("/usr/lib", "llvm*")
                        Dim candidate = Path.Combine(llvmDir, "bin")
                        If File.Exists(Path.Combine(candidate, "clang")) Then Return candidate
                    Next
                End If
            Catch
            End Try

            Return "/usr/bin"
        End Function

        ''' <summary>Find an executable in binDir first and then PATH.</summary>
        Public Shared Function FindTool(baseName As String, binDir As String) As String
            Dim fileName = If(PlatformTarget.IsWindows, baseName & ".exe", baseName)
            If Not String.IsNullOrWhiteSpace(binDir) Then
                Dim direct = Path.Combine(binDir, fileName)
                If File.Exists(direct) Then Return direct
            End If
            Try
                If PlatformTarget.IsWindows AndAlso Not String.IsNullOrWhiteSpace(binDir) Then
                    Dim candidate = Path.Combine(binDir, baseName)
                    If File.Exists(candidate) Then Return candidate
                End If
            Catch
            End Try
            Dim pathEnv = Environment.GetEnvironmentVariable("PATH")
            If Not String.IsNullOrWhiteSpace(pathEnv) Then
                For Each dirEntry In pathEnv.Split(Path.PathSeparator)
                    If String.IsNullOrWhiteSpace(dirEntry) Then Continue For
                    Try
                        Dim candidate = Path.Combine(dirEntry.Trim(""""c), fileName)
                        If File.Exists(candidate) Then Return candidate
                    Catch
                    End Try
                Next
            End If
            Return Nothing
        End Function

        Public Shared Function ClangPath(binDir As String) As String
            Return FindTool("clang", binDir)
        End Function

        Public Shared Function ArchiveToolPath(binDir As String) As String
            If PlatformTarget.IsWindows Then
                Dim llvmLib = Path.Combine(binDir, "llvm-lib.exe")
                If File.Exists(llvmLib) Then Return llvmLib
                Return FindTool("llvm-lib", binDir)
            End If
            Dim llvmAr = FindTool("llvm-ar", binDir)
            If llvmAr IsNot Nothing Then Return llvmAr
            Return FindTool("ar", binDir)
        End Function

        ''' <summary>Compile textual LLVM IR into a native object file for the given target triple.</summary>
        Public Shared Function CompileIrToObject(irFile As String, objFile As String, targetTriple As String,
                                                 binDir As String, timeoutMs As Integer, ByRef errorText As String) As Boolean
            errorText = Nothing
            If PlatformTarget.IsWindows Then
                Dim options As New LLVMOptions With {
                    .TargetTriple = targetTriple,
                    .LLVMBinDir = binDir,
                    .TimeoutMs = timeoutMs
                }
                Dim objTool = LLVMCompiler.CompileIR(irFile, objFile, options, LLVMOutputKind.ObjectFile)
                If objTool.Success Then Return True
                errorText = FailureTextOf(objTool)
                Return False
            End If

            Dim clang = ClangPath(binDir)
            If clang Is Nothing Then
                errorText = "clang was not found in " & binDir & " or PATH"
                Return False
            End If
            Dim args As New List(Of String) From {
                "-c", irFile,
                "-o", objFile,
                "-fPIC",
                "-O2",
                "--target=" & targetTriple,
                "-Wno-override-module"
            }
            Dim run = RunProcess(clang, args, Path.GetDirectoryName(Path.GetFullPath(objFile)), timeoutMs)
            If run.Success Then Return True
            errorText = run.FailureText()
            Return False
        End Function

        ''' <summary>Link the object, runtime object and referenced static archives into a native executable.</summary>
        Public Shared Function LinkExecutable(objectFile As String, runtimeObject As String, referenceLibraries As IEnumerable(Of String),
                                              outputFile As String, targetTriple As String, binDir As String, timeoutMs As Integer,
                                              ByRef errorText As String) As Boolean
            errorText = Nothing
            Dim clang = ClangPath(binDir)
            If clang Is Nothing Then
                errorText = "clang was not found in " & binDir & " or PATH"
                Return False
            End If
            Dim args As New List(Of String) From {objectFile, runtimeObject}
            If referenceLibraries IsNot Nothing Then args.AddRange(referenceLibraries)
            args.Add("-o")
            args.Add(outputFile)
            args.Add("--target=" & targetTriple)
            AppendSystemLibraries(args)
            Dim run = RunProcess(clang, args, Path.GetDirectoryName(Path.GetFullPath(outputFile)), timeoutMs)
            If run.Success Then Return True
            errorText = run.FailureText()
            Return False
        End Function

        ''' <summary>Link the object, runtime object and referenced static archives into a shared library.</summary>
        Public Shared Function LinkSharedLibrary(objectFile As String, runtimeObject As String, referenceLibraries As IEnumerable(Of String),
                                                 outputFile As String, targetTriple As String, binDir As String, timeoutMs As Integer,
                                                 ByRef errorText As String) As Boolean
            errorText = Nothing
            Dim clang = ClangPath(binDir)
            If clang Is Nothing Then
                errorText = "clang was not found in " & binDir & " or PATH"
                Return False
            End If
            Dim args As New List(Of String) From {"-shared", "-o", outputFile, objectFile, runtimeObject}
            If referenceLibraries IsNot Nothing Then args.AddRange(referenceLibraries)
            args.Add("--target=" & targetTriple)
            If PlatformTarget.IsLinux Then args.Add("-fPIC")
            AppendSystemLibraries(args)
            Dim run = RunProcess(clang, args, Path.GetDirectoryName(Path.GetFullPath(outputFile)), timeoutMs)
            If run.Success Then Return True
            errorText = run.FailureText()
            Return False
        End Function

        ''' <summary>
        ''' Create a static library containing the given objects and the members of referenced archives.
        ''' Windows uses llvm-lib; Linux uses llvm-ar/ar with an MRI script so referenced archives are merged.
        ''' </summary>
        Public Shared Function ArchiveStaticLibrary(archiveFile As String, objects As IEnumerable(Of String), referenceLibraries As IEnumerable(Of String),
                                                    binDir As String, timeoutMs As Integer, ByRef errorText As String) As Boolean
            errorText = Nothing
            Dim tool = ArchiveToolPath(binDir)
            If tool Is Nothing Then
                errorText = "no archive tool (llvm-lib on Windows, llvm-ar/ar on Linux) was found in " & binDir & " or PATH"
                Return False
            End If
            Dim objectList = If(objects, Enumerable.Empty(Of String)()).Where(Function(p) Not String.IsNullOrWhiteSpace(p)).ToList()
            Dim refList = If(referenceLibraries, Enumerable.Empty(Of String)()).Where(Function(p) Not String.IsNullOrWhiteSpace(p)).ToList()
            Dim workDir = Path.GetDirectoryName(Path.GetFullPath(archiveFile))

            If PlatformTarget.IsWindows Then
                Dim args As New List(Of String) From {"/nologo", "/out:" & archiveFile}
                args.AddRange(objectList)
                args.AddRange(refList)
                Dim run = RunProcess(tool, args, workDir, timeoutMs)
                If run.Success Then Return True
                errorText = run.FailureText()
                Return False
            End If

            Try
                If File.Exists(archiveFile) Then File.Delete(archiveFile)
            Catch
            End Try

            Dim script As New StringBuilder()
            script.AppendLine("CREATE """ & archiveFile & """")
            For Each obj In objectList
                script.AppendLine("ADDMOD """ & obj & """")
            Next
            For Each refLib In refList
                script.AppendLine("ADDLIB """ & refLib & """")
            Next
            script.AppendLine("SAVE")
            script.AppendLine("END")

            Dim runAr = RunProcess(tool, New String() {"-M"}, workDir, timeoutMs, script.ToString())
            If runAr.Success AndAlso File.Exists(archiveFile) Then Return True
            errorText = If(runAr.Success, "archive tool did not create '" & archiveFile & "'", runAr.FailureText())
            Return False
        End Function

        Private Shared Sub AppendSystemLibraries(args As List(Of String))
            If Not PlatformTarget.IsLinux Then Return
            args.Add("-lm")
            args.Add("-ldl")
            args.Add("-lpthread")
        End Sub

        Friend Shared Function FailureTextOf(tool As LLVMToolResult) As String
            If tool Is Nothing Then Return "unknown LLVM error"
            Dim detail = If(String.IsNullOrWhiteSpace(tool.ErrorMessage), tool.StdErr, tool.ErrorMessage)
            If String.IsNullOrWhiteSpace(detail) Then detail = tool.StdOut
            If String.IsNullOrWhiteSpace(detail) Then detail = "exit code " & tool.ExitCode.ToString()
            Return detail.Trim()
        End Function

        Public Shared Function RunProcess(exe As String, args As IEnumerable(Of String), workDir As String, timeoutMs As Integer,
                                          Optional stdinText As String = Nothing) As ToolRunResult
            Dim result As New ToolRunResult()
            Try
                If String.IsNullOrWhiteSpace(exe) OrElse Not File.Exists(exe) Then
                    result.ErrorMessage = "tool was not found at " & If(exe, "<empty>")
                    result.ExitCode = -1
                    Return result
                End If
                Dim psi As New ProcessStartInfo With {
                    .FileName = exe,
                    .UseShellExecute = False,
                    .RedirectStandardOutput = True,
                    .RedirectStandardError = True,
                    .CreateNoWindow = True
                }
                If stdinText IsNot Nothing Then psi.RedirectStandardInput = True
                If Not String.IsNullOrWhiteSpace(workDir) AndAlso Directory.Exists(workDir) Then psi.WorkingDirectory = workDir
                For Each arg In args
                    psi.ArgumentList.Add(arg)
                Next
                Using proc = Process.Start(psi)
                    If proc Is Nothing Then
                        result.ErrorMessage = "failed to start " & exe
                        result.ExitCode = -1
                        Return result
                    End If
                    Dim outTask = proc.StandardOutput.ReadToEndAsync()
                    Dim errTask = proc.StandardError.ReadToEndAsync()
                    If stdinText IsNot Nothing Then
                        proc.StandardInput.Write(stdinText)
                        proc.StandardInput.Close()
                    End If
                    If timeoutMs > 0 Then
                        If Not proc.WaitForExit(timeoutMs) Then
                            Try
                                proc.Kill(True)
                            Catch
                            End Try
                            result.ExitCode = -1
                            result.ErrorMessage = "tool timed out: " & exe
                            Return result
                        End If
                    Else
                        proc.WaitForExit()
                    End If
                    result.StdOut = outTask.GetAwaiter().GetResult()
                    result.StdErr = errTask.GetAwaiter().GetResult()
                    result.ExitCode = proc.ExitCode
                    result.Success = proc.ExitCode = 0
                End Using
            Catch ex As Exception
                result.ExitCode = -1
                result.ErrorMessage = ex.Message
            End Try
            Return result
        End Function

    End Class

End Namespace
