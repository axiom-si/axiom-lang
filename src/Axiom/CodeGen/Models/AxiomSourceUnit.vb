Namespace CodeGen.Models

    ''' <summary>One AXIOM source file supplied to the multi-file LLVM backend.</summary>
    Public NotInheritable Class AxiomSourceUnit
        Public ReadOnly Property FileName As String
        Public ReadOnly Property SourceText As String

        Public Sub New(fileName As String, sourceText As String)
            Me.FileName = fileName
            Me.SourceText = sourceText
        End Sub
    End Class
End Namespace