Imports Axiom.Diagnostics

Namespace Project

    Public NotInheritable Class AxiomProjectLoadResult
        Public ReadOnly Property Project As AxiomProject
        Public ReadOnly Property Diagnostics As IReadOnlyList(Of AxiomDiagnostic)

        Public Sub New(project As AxiomProject, diagnostics As IReadOnlyList(Of AxiomDiagnostic))
            Me.Project = project
            Me.Diagnostics = diagnostics
        End Sub

        Public ReadOnly Property Success As Boolean
            Get
                If Project Is Nothing Then Return False
                For Each d In Diagnostics
                    If String.Equals(d.Severity, "error", StringComparison.OrdinalIgnoreCase) Then Return False
                Next
                Return True
            End Get
        End Property
    End Class
End Namespace