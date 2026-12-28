
Namespace CodeGen.CommandLine

    ''' <summary>One v2 typed command-line parameter discovered from [@argument]/[@parameter] annotations.</summary>
    Public NotInheritable Class CliArgumentModel
        Public Property ParameterName As String = String.Empty
        Public Property Token As String = String.Empty
        Public Property Kind As String = String.Empty ' Str, Int, F64, Bool
        Public Property IsOpt As Boolean
        Public Property Required As Boolean
        Public Property IsOptional As Boolean
        Public Property HasDefault As Boolean
        Public Property DefaultLiteral As String = String.Empty
        Public Property DefaultText As String = String.Empty
        Public Property Description As String = String.Empty
    End Class
End Namespace