Namespace Project

    ''' <summary>A named UTF-8 text file embedded in the compiled project output.</summary>
    Public NotInheritable Class AxiomProjectResource
        Public Property Name As String = String.Empty
        Public Property RelativePath As String = String.Empty
        Public Property FullPath As String = String.Empty
        Public Property Content As Byte() = Array.Empty(Of Byte)()
    End Class
End Namespace