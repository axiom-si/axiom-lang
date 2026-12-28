
Namespace CodeGen.CommandLine

    ''' <summary>Compile-time CLI model (the AXIOM replacement for scibasic reflection metadata).</summary>
    Public NotInheritable Class CliModel
        Public Property ToolName As String = "axiom-cli"
        Public Property Description As String = String.Empty
        Public Property Commands As New List(Of CliCommandModel)()
        Public Property Hooks As New Dictionary(Of String, CliHookModel)(StringComparer.Ordinal)
        Public Property HasContainerAnnotation As Boolean
    End Class
End Namespace