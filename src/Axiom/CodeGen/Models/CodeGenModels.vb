Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen.Models

    Friend NotInheritable Class GlobalBinding
        Public Property Name As String
        Public Property IRName As String
        Public Property ValueType As AxType
        Public Property Declaration As DefDeclaration
    End Class

    Friend NotInheritable Class VariableSlot
        Public Property Name As String
        Public Property ValueType As AxType
        ''' <summary>Register holding the pointer returned by alloca (ptrs are opaque in LLVM 15+).</summary>
        Public Property Slot As IRRegister
    End Class

    Friend NotInheritable Class LoopContext
        Public Property HeaderLabel As String
        Public Property Slots As New List(Of VariableSlot)()
    End Class

    Friend NotInheritable Class BlockContext
        Public Property Label As String
        Public Property ExitLabel As String
        Public Property ResultSlot As IRRegister
        Public Property ResultType As AxType
    End Class

End Namespace
