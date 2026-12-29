Imports Axiom.Syntax

Namespace CodeGen.Models

    ''' <summary>An exported record declaration imported from a referenced static AXIOM library project.</summary>
    Public NotInheritable Class AxiomExternalRecord
        Public ReadOnly Property Name As String
        Public ReadOnly Property SourceFile As String
        Public ReadOnly Property Declaration As RecordDeclaration

        Public Sub New(name As String, sourceFile As String, declaration As RecordDeclaration)
            Me.Name = name
            Me.SourceFile = sourceFile
            Me.Declaration = declaration
        End Sub
    End Class
End Namespace
