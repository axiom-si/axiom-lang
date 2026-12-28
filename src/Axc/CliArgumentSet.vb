
''' <summary>Argument values parsed from the raw tokens of a CommandLine.</summary>
Public NotInheritable Class CliArgumentSet
    Public Property OutputFormat As String = String.Empty
    Public ReadOnly Property Files As New List(Of String)()
    Public ReadOnly Property Flags As New HashSet(Of String)(StringComparer.OrdinalIgnoreCase)
    Public ReadOnly Property Options As New Dictionary(Of String, String)(StringComparer.OrdinalIgnoreCase)
    ''' <summary>Compilation symbols defined via --define &lt;SYMBOL&gt; (used by [@conditional]).</summary>
    Public ReadOnly Property Defines As New List(Of String)()

    Public Function FirstFile() As String
        For Each item In Files
            If Not String.IsNullOrWhiteSpace(item) Then Return item
        Next
        Return Nothing
    End Function

    Public Function HasFlag(flag As String) As Boolean
        Return Flags.Contains(flag)
    End Function

    Public Function GetOption(name As String) As String
        Dim value As String = Nothing
        If Options.TryGetValue(name, value) Then Return value
        Return Nothing
    End Function
End Class