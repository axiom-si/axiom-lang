Imports Axiom.Diagnostics

Namespace Syntax

    Public NotInheritable Class LexResult
        Public ReadOnly Property Tokens As IReadOnlyList(Of Token)
        Public ReadOnly Property Diagnostics As IReadOnlyList(Of AxiomDiagnostic)

        Public Sub New(tokens As IReadOnlyList(Of Token), diagnostics As IReadOnlyList(Of AxiomDiagnostic))
            Me.Tokens = tokens
            Me.Diagnostics = diagnostics
        End Sub

        Public ReadOnly Property HasErrors As Boolean
            Get
                For Each d In Diagnostics
                    If String.Equals(d.Severity, "error", StringComparison.OrdinalIgnoreCase) Then Return True
                Next
                Return False
            End Get
        End Property
    End Class
End Namespace