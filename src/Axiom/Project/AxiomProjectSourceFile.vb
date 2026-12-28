Namespace Project

    Public NotInheritable Class AxiomProjectSourceFile
        Public ReadOnly Property FullPath As String
        Public ReadOnly Property RelativePath As String

        Public Sub New(fullPath As String, relativePath As String)
            Me.FullPath = fullPath
            Me.RelativePath = relativePath
        End Sub
    End Class

End Namespace