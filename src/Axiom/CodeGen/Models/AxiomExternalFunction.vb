Imports Axiom.Syntax

Namespace CodeGen.Models

    ''' <summary>An exported AXIOM defn imported from a referenced static AXIOM library project.</summary>
    Public NotInheritable Class AxiomExternalFunction
        Public ReadOnly Property Name As String
        Public ReadOnly Property SourceFile As String
        Public ReadOnly Property Declaration As DefnDeclaration

        Public Sub New(name As String, sourceFile As String, declaration As DefnDeclaration)
            Me.Name = name
            Me.SourceFile = sourceFile
            Me.Declaration = declaration
        End Sub
    End Class
End Namespace