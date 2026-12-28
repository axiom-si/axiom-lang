
Namespace CodeGen.CommandLine

    ''' <summary>One RunCLI-style hook discovered from [@execute_*] on a defn.</summary>
    Public NotInheritable Class CliHookModel
        Public Property Kind As String = String.Empty ' empty, file, not_found, query
        Public Property FunctionName As String = String.Empty
        Public Property ReturnsUnit As Boolean
    End Class
End Namespace