Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics

Namespace Project.Compiler


    ''' <summary>Result of compiling an *.axproj project into a native library and VB.NET interop module.</summary>
    Public NotInheritable Class AxiomProjectBuildResult
        Public Property Project As AxiomProject
        Public Property SourceFiles As IReadOnlyList(Of String)
        Public Property IrResult As AxiomIrResult
        Public Property Diagnostics As IReadOnlyList(Of AxiomDiagnostic)
        Public Property Success As Boolean
        Public Property OutputDirectory As String
        Public Property IrFile As String
        Public Property ObjectFile As String
        Public Property StaticLibraryFile As String
        Public Property DllFile As String
        Public Property ExecutableFile As String = String.Empty
        Public Property InteropFile As String
        Public Property HeaderFile As String = String.Empty
        Public Property AnnotationManifestFile As String = String.Empty
        Public Property ExportedFunctions As IReadOnlyList(Of AxiomApiFunction)
        Public Property LlvmExitCode As Integer
        Public Property LlvmErrorText As String
    End Class
End Namespace