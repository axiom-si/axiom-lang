Imports Axiom.CodeGen.Annotations
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen.Models

    ''' <summary>Result of parsing + LLVM IR object generation.</summary>
    Public NotInheritable Class AxiomIrResult
        Public ReadOnly Property Success As Boolean
        Public ReadOnly Property Program As ProgramNode
        Public ReadOnly Property Diagnostics As IReadOnlyList(Of AxiomDiagnostic)
        ''' <summary>The generated managed LLVM IR module object (Nothing on failure).</summary>
        Public ReadOnly Property IRModule As IRModule
        ''' <summary>Textual LLVM IR (Nothing on failure).</summary>
        Public ReadOnly Property IRText As String
        ''' <summary>Functions exported as C ABI APIs (library mode).</summary>
        Public ReadOnly Property ExportedFunctions As IReadOnlyList(Of AxiomApiFunction)
        ''' <summary>Custom annotations collected from the parsed source units.</summary>
        Public Property Annotations As New List(Of AnnotationRecord)()

        Friend Sub New(success As Boolean, program As ProgramNode, diagnostics As IReadOnlyList(Of AxiomDiagnostic), irModule As IRModule, irText As String,
                       Optional exportedFunctions As IEnumerable(Of AxiomApiFunction) = Nothing,
                       Optional annotations As IEnumerable(Of AnnotationRecord) = Nothing)
            Me.Success = success
            Me.Program = program
            Me.Diagnostics = diagnostics
            Me.IRModule = irModule
            Me.IRText = irText
            Me.ExportedFunctions = If(exportedFunctions Is Nothing, CType(New List(Of AxiomApiFunction)(), IReadOnlyList(Of AxiomApiFunction)), New List(Of AxiomApiFunction)(exportedFunctions).AsReadOnly())
            If annotations IsNot Nothing Then Me.Annotations.AddRange(annotations)
        End Sub
    End Class

End Namespace