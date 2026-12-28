Imports Axiom.Diagnostics

Namespace CodeGen.Models

    ''' <summary>Result of compiling AXIOM source through LLVM to a native x64 program.</summary>
    Public NotInheritable Class AxiomBuildResult
        Public ReadOnly Property IRResult As AxiomIrResult
        Public ReadOnly Property Success As Boolean
        Public ReadOnly Property OutputFile As String
        Public ReadOnly Property IrFile As String
        Public ReadOnly Property Diagnostics As IReadOnlyList(Of AxiomDiagnostic)
        Public ReadOnly Property LlvmExitCode As Integer
        Public ReadOnly Property LlvmErrorText As String

        Friend Sub New(irResult As AxiomIrResult, success As Boolean, outputFile As String, irFile As String,
                       diagnostics As IReadOnlyList(Of AxiomDiagnostic), llvmExitCode As Integer, llvmErrorText As String)
            Me.IRResult = irResult
            Me.Success = success
            Me.OutputFile = outputFile
            Me.IrFile = irFile
            Me.Diagnostics = diagnostics
            Me.LlvmExitCode = llvmExitCode
            Me.LlvmErrorText = llvmErrorText
        End Sub
    End Class

End Namespace