Namespace Diagnostics

    ''' <summary>Human-readable explanation for a diagnostic code.</summary>
    Public NotInheritable Class DiagnosticHelpEntry
        Public ReadOnly Property Code As String
        Public ReadOnly Property Title As String
        Public ReadOnly Property Explanation As String
        Public ReadOnly Property RepairPlan As String

        Public Sub New(code As String, title As String, explanation As String, repairPlan As String)
            Me.Code = code
            Me.Title = title
            Me.Explanation = explanation
            Me.RepairPlan = repairPlan
        End Sub

        Public Function FormatText() As String
            Return Code & " — " & Title & Environment.NewLine &
               Environment.NewLine &
               "Explanation:" & Environment.NewLine &
               Explanation & Environment.NewLine &
               Environment.NewLine &
               "Repair plan:" & Environment.NewLine &
               RepairPlan
        End Function
    End Class
End Namespace