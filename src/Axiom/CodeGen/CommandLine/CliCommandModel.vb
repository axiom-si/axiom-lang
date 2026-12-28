
Namespace CodeGen.CommandLine

    ''' <summary>One CLI subcommand discovered from [@export_api ...] on a defn.</summary>
    Public NotInheritable Class CliCommandModel
        Public Property Name As String = String.Empty
        Public Property FunctionName As String = String.Empty
        Public Property Description As String = String.Empty
        Public Property Usage As String = String.Empty
        Public Property Example As String = String.Empty
        Public Property Note As String = String.Empty
        Public Property ReturnsUnit As Boolean
        Public Property Arguments As New List(Of CliArgumentModel)()
    End Class
End Namespace