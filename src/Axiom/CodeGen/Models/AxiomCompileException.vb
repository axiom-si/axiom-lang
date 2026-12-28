Imports Axiom.Diagnostics

Namespace CodeGen.Models

    Friend NotInheritable Class AxiomCompileException
        Inherits Exception

        Public ReadOnly Property Code As String
        Public ReadOnly Property Span As SourceSpan
        Public ReadOnly Property Hint As String
        Public ReadOnly Property FileName As String

        Public Sub New(code As String, span As SourceSpan, message As String, Optional hint As String = Nothing, Optional fileName As String = Nothing)
            MyBase.New(message)
            Me.Code = code
            Me.Span = span
            Me.Hint = hint
            Me.FileName = fileName
        End Sub
    End Class
End Namespace