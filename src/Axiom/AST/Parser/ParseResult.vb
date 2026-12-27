Imports Axiom.Diagnostics

Namespace Syntax

    Public NotInheritable Class ParseResult
        Public ReadOnly Property Program As ProgramNode
        Public ReadOnly Property Diagnostics As IReadOnlyList(Of AxiomDiagnostic)
        Public ReadOnly Property Tokens As IReadOnlyList(Of Token)

        Public Sub New(program As ProgramNode, diagnostics As IReadOnlyList(Of AxiomDiagnostic), tokens As IReadOnlyList(Of Token))
            Me.Program = program
            Me.Diagnostics = diagnostics
            Me.Tokens = tokens
        End Sub

        Public ReadOnly Property HasErrors As Boolean
            Get
                For Each d In Diagnostics
                    If String.Equals(d.Severity, "error", StringComparison.OrdinalIgnoreCase) Then Return True
                Next
                Return False
            End Get
        End Property

        Public Function ToJson() As String
            Dim sb As New System.Text.StringBuilder()
            sb.Append("{""ok"":")
            sb.Append(If(HasErrors, "false", "true"))
            sb.Append(",""diags"":[")
            For i As Integer = 0 To Diagnostics.Count - 1
                If i > 0 Then sb.Append(",")
                sb.Append(DiagnosticBag.DiagnosticJson(Diagnostics(i)))
            Next
            sb.Append("]}")
            Return sb.ToString()
        End Function
    End Class
End Namespace