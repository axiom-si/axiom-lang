
Imports Axiom.Diagnostics

Namespace Formatter

    ''' <summary>Result of canonical formatting attempt.</summary>
    Public NotInheritable Class CanonicalFormatResult
        Public ReadOnly Property Output As String
        Public ReadOnly Property Diagnostics As IReadOnlyList(Of AxiomDiagnostic)
        Public ReadOnly Property Ok As Boolean

        Public Sub New(output As String, diagnostics As IReadOnlyList(Of AxiomDiagnostic), ok As Boolean)
            Me.Output = output
            Me.Diagnostics = diagnostics
            Me.Ok = ok
        End Sub
    End Class
End Namespace