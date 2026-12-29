Imports System.IO
Imports Axiom.CodeGen

Namespace Project

    ''' <summary>Deserialized AXIOM project file (*.axproj, JSON).</summary>
    Public NotInheritable Class AxiomProject
        Public Property ProjectFile As String = String.Empty
        Public Property ProjectDirectory As String = String.Empty
        Public Property Name As String = String.Empty
        Public Property Version As String = "1.0.0"
        Public Property Description As String = String.Empty
        Public Property Author As String = String.Empty
        Public Property OutputType As String = "library"
        Public Property OutputName As String = String.Empty
        Public Property OutputDirectory As String = "bin"
        Public Property RootNamespace As String = String.Empty
        Public Property InteropModule As String = String.Empty
        Public Property InteropFile As String = String.Empty
        Public Property GenerateInterop As Boolean = True
        ''' <summary>Generate a C/C++ header for exported functions (default true for library/staticLibrary projects).</summary>
        Public Property GenerateHeader As Boolean = True
        Public Property HeaderFile As String = String.Empty
        Public Property TargetTriple As String = PlatformTarget.HostTargetTriple
        Public Property LlvmBinDir As String = Nothing
        Public Property Sources As New List(Of String)()
        Public Property Excludes As New List(Of String)()
        Public Property Exports As New List(Of String)()
        Public Property References As New List(Of String)()
        Public Property Resources As New List(Of AxiomProjectResource)()

        Public ReadOnly Property IsStaticLibrary As Boolean
            Get
                Return String.Equals(OutputType, "staticlibrary", StringComparison.OrdinalIgnoreCase)
            End Get
        End Property

        Public ReadOnly Property IsLibrary As Boolean
            Get
                Return String.Equals(OutputType, "library", StringComparison.OrdinalIgnoreCase) OrElse IsStaticLibrary
            End Get
        End Property

        Public ReadOnly Property IsExecutable As Boolean
            Get
                Return String.Equals(OutputType, "executable", StringComparison.OrdinalIgnoreCase)
            End Get
        End Property

        Public Function ResolveProjectPath(relativeOrAbsolute As String) As String
            If String.IsNullOrWhiteSpace(relativeOrAbsolute) Then relativeOrAbsolute = "."
            If Path.IsPathRooted(relativeOrAbsolute) Then Return Path.GetFullPath(relativeOrAbsolute)
            Return Path.GetFullPath(Path.Combine(ProjectDirectory, relativeOrAbsolute))
        End Function

        Public Function ResolveOutputDirectory() As String
            Return ResolveProjectPath(OutputDirectory)
        End Function

        Public Function ResolveInteropFile() As String
            If Not String.IsNullOrWhiteSpace(InteropFile) Then Return ResolveProjectPath(InteropFile)
            Return Path.Combine(ResolveOutputDirectory(), InteropModule & ".vb")
        End Function

        Public Function ResolveHeaderFile() As String
            If Not String.IsNullOrWhiteSpace(HeaderFile) Then Return ResolveProjectPath(HeaderFile)
            Return Path.Combine(ResolveOutputDirectory(), OutputName & ".h")
        End Function

        Public Function GetDllFileName() As String
            Return PlatformTarget.SharedLibraryFileName(OutputName)
        End Function

        Public Function GetStaticLibraryFileName() As String
            Return PlatformTarget.StaticLibraryFileName(OutputName)
        End Function
    End Class

End Namespace
