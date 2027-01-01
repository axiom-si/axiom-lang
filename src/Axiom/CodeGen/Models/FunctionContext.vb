Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen.Models

    ''' <summary>State for one LLVM IR function being emitted.</summary>
    Friend NotInheritable Class FunctionContext
        Public Property Fn As IRFunction
        Public Property EntryBlock As IRBasicBlock
        Public Property CurrentBlock As IRBasicBlock
        Public Property BlockTerminated As Boolean
        Public Property RegCounter As Integer
        Public ReadOnly Property Scopes As New List(Of Dictionary(Of String, VariableSlot))()
        Public ReadOnly Property LoopStack As New Stack(Of LoopContext)()
        Public ReadOnly Property BlockStack As New Stack(Of BlockContext)()

        Public Sub New(fn As IRFunction, entryBlock As IRBasicBlock)
            Me.Fn = fn
            Me.EntryBlock = entryBlock
            Me.CurrentBlock = entryBlock
            Me.BlockTerminated = False
        End Sub

        Public Sub PushScope()
            Scopes.Add(New Dictionary(Of String, VariableSlot)(StringComparer.Ordinal))
        End Sub

        Public Sub PopScope()
            If Scopes.Count > 0 Then Scopes.RemoveAt(Scopes.Count - 1)
        End Sub

        Public Function CurrentScope() As Dictionary(Of String, VariableSlot)
            If Scopes.Count = 0 Then PushScope()
            Return Scopes(Scopes.Count - 1)
        End Function

        Public Sub AddVariable(name As String, type As AxType, slot As IRRegister)
            CurrentScope()(name) = New VariableSlot With {.Name = name, .ValueType = type, .Slot = slot}
        End Sub

        Public Function LookupVariable(name As String) As VariableSlot
            For i As Integer = Scopes.Count - 1 To 0 Step -1
                Dim found As VariableSlot = Nothing
                If Scopes(i).TryGetValue(name, found) Then Return found
            Next
            Return Nothing
        End Function
    End Class
End Namespace