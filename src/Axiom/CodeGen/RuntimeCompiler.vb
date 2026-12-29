Imports System.IO
Imports System.Reflection
Imports System.Security.Cryptography
Imports System.Text

Namespace CodeGen

    ''' <summary>
    ''' Compiles and caches the embedded C standard-library runtime (axiom_rt.c)
    ''' so it can be linked into AXIOM executables and native libraries.
    ''' </summary>
    Friend Module AxiomRuntime

        Private Const ResourceName As String = "Axiom.Runtime.axiom_rt.c"
        Private _cachedDir As String
        Private _cachedObj As String

        Public Function GetRuntimeSource() As String
            Dim asm = Assembly.GetExecutingAssembly()
            Using stream = asm.GetManifestResourceStream(ResourceName)
                If stream Is Nothing Then
                    Throw New InvalidOperationException("embedded runtime resource '" & ResourceName & "' was not found")
                End If
                Using reader As New StreamReader(stream, Encoding.UTF8)
                    Return reader.ReadToEnd()
                End Using
            End Using
        End Function

        ''' <summary>Compile (or reuse cached) runtime object; returns Nothing on failure.</summary>
        Public Function EnsureRuntimeObject(llvmBinDir As String, timeoutMs As Integer, ByRef errorMessage As String,
                                            Optional targetTriple As String = Nothing) As String
            errorMessage = Nothing
            Try
                If _cachedObj IsNot Nothing AndAlso File.Exists(_cachedObj) Then Return _cachedObj
                Dim triple = PlatformTarget.ResolveTargetTriple(targetTriple)
                Dim binDir = NativeToolchain.ResolveBinDir(llvmBinDir)
                Dim clangExe = NativeToolchain.ClangPath(binDir)
                If clangExe Is Nothing Then
                    errorMessage = "clang was not found in " & binDir & " or PATH"
                    Return Nothing
                End If

                Dim source = GetRuntimeSource()
                Dim objExt = PlatformTarget.ObjectExtension()
                Dim hash As String = ShortHash(source & "|" & triple & "|" & objExt)
                Dim dirName = "axm-runtime-" & hash
                Dim dir = If(_cachedDir, Path.Combine(Path.GetTempPath(), dirName))
                Directory.CreateDirectory(dir)
                Dim cPath = Path.Combine(dir, "axiom_rt.c")
                Dim objPath = Path.Combine(dir, "axiom_rt" & objExt)
                If Not File.Exists(objPath) OrElse Not File.Exists(cPath) Then
                    File.WriteAllText(cPath, source, New UTF8Encoding(False))
                    Dim args As New List(Of String) From {
                        "-c", cPath,
                        "-o", objPath,
                        "--target=" & triple,
                        "-O2"
                    }
                    If PlatformTarget.IsLinux Then
                        args.Add("-fPIC")
                        args.Add("-Wno-unused-function")
                    End If
                    Dim run = NativeToolchain.RunProcess(clangExe, args, dir, timeoutMs)
                    If Not run.Success Then
                        errorMessage = "AXIOM runtime compile failed (clang exit " & run.ExitCode & "): " & run.FailureText()
                        Return Nothing
                    End If
                End If
                _cachedDir = dir
                _cachedObj = objPath
                Return objPath
            Catch ex As Exception
                errorMessage = "AXIOM runtime compile error: " & ex.Message
                Return Nothing
            End Try
        End Function

        Private Function ShortHash(text As String) As String
            Using sha = SHA256.Create()
                Dim bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(text))
                Dim sb As New StringBuilder()
                For i As Integer = 0 To 3
                    sb.Append(bytes(i).ToString("x2"))
                Next
                Return sb.ToString()
            End Using
        End Function

    End Module

End Namespace
