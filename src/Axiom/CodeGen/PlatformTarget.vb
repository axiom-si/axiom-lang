Imports System.IO
Imports System.Runtime.InteropServices

Namespace CodeGen

    ''' <summary>
    ''' Host platform and target-triple helpers for the x64 Windows and Linux LLVM toolchains.
    ''' AXIOM compiles native binaries for the current host OS; a project that declares the
    ''' other OS triple is mapped to the host triple so existing *.axproj files build unchanged.
    ''' </summary>
    Public NotInheritable Class PlatformTarget

        Public Const WindowsTargetTriple As String = "x86_64-pc-windows-msvc"
        Public Const LinuxTargetTriple As String = "x86_64-unknown-linux-gnu"

        Public Shared ReadOnly Property IsWindows As Boolean
            Get
                Return RuntimeInformation.IsOSPlatform(OSPlatform.Windows)
            End Get
        End Property

        Public Shared ReadOnly Property IsLinux As Boolean
            Get
                Return RuntimeInformation.IsOSPlatform(OSPlatform.Linux)
            End Get
        End Property

        ''' <summary>Default target triple for native builds on the current host.</summary>
        Public Shared ReadOnly Property HostTargetTriple As String
            Get
                If IsLinux Then Return LinuxTargetTriple
                Return WindowsTargetTriple
            End Get
        End Property

        ''' <summary>Map supported target triple spellings to their canonical form; Nothing when unknown.</summary>
        Public Shared Function NormalizeTargetTriple(triple As String) As String
            Dim t = If(triple, String.Empty).Trim()
            If t.Length = 0 Then Return HostTargetTriple
            Select Case t.ToLowerInvariant()
                Case "x86_64-pc-windows-msvc", "x86_64-windows-msvc", "x64-windows", "windows", "win64"
                    Return WindowsTargetTriple
                Case "x86_64-unknown-linux-gnu", "x86_64-pc-linux-gnu", "x86_64-linux-gnu", "x86_64-linux", "x64-linux", "linux-x64", "linux"
                    Return LinuxTargetTriple
                Case Else
                    Return Nothing
            End Select
        End Function

        Public Shared Function IsValidTargetTriple(triple As String) As Boolean
            Return NormalizeTargetTriple(triple) IsNot Nothing
        End Function

        ''' <summary>Resolve the effective build triple for this host; throws on unknown triples.</summary>
        Public Shared Function ResolveTargetTriple(configured As String) As String
            Dim normalized = NormalizeTargetTriple(configured)
            If normalized Is Nothing Then
                Throw New ArgumentException("targetTriple '" & configured & "' is not supported")
            End If
            ' Only host-native output is supported, so existing Windows-triple axproj files
            ' are built for x64 Linux on Linux hosts (and vice versa on Windows).
            Return HostTargetTriple
        End Function

        Public Shared Function IsLinuxTarget(triple As String) As Boolean
            Return String.Equals(NormalizeTargetTriple(triple), LinuxTargetTriple, StringComparison.OrdinalIgnoreCase)
        End Function

        Public Shared Function ExecutableExtension() As String
            Return If(IsWindows, ".exe", String.Empty)
        End Function

        Public Shared Function ObjectExtension() As String
            Return If(IsWindows, ".obj", ".o")
        End Function

        Public Shared Function ExecutableFileName(baseName As String) As String
            Return baseName & ExecutableExtension()
        End Function

        ''' <summary>Path of the default executable for an AXIOM source file on this host.</summary>
        Public Shared Function DefaultExecutablePath(sourcePath As String) As String
            Dim full = Path.GetFullPath(sourcePath)
            Dim dir = Path.GetDirectoryName(full)
            Dim name = Path.GetFileNameWithoutExtension(full)
            Return Path.Combine(If(dir, String.Empty), ExecutableFileName(name))
        End Function

        ''' <summary>Shared library file name: .dll on Windows, lib*.so on Linux.</summary>
        Public Shared Function SharedLibraryFileName(baseName As String) As String
            If IsWindows Then Return baseName & ".dll"
            Return "lib" & baseName & ".so"
        End Function

        ''' <summary>Static library file name: .lib on Windows, lib*.a on Linux.</summary>
        Public Shared Function StaticLibraryFileName(baseName As String) As String
            If IsWindows Then Return baseName & ".lib"
            Return "lib" & baseName & ".a"
        End Function

    End Class

End Namespace
