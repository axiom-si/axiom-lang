Namespace CodeGen.Models

    ''' <summary>Description of a record field used across the exported C ABI.</summary>
    Public NotInheritable Class AxiomApiRecordField
        Public ReadOnly Property Name As String
        Public ReadOnly Property CTypeName As String
        Public ReadOnly Property ApiType As AxiomApiType

        Public Sub New(name As String, cAbiType As String, apiType As AxiomApiType)
            Me.Name = name
            Me.CTypeName = cAbiType
            Me.ApiType = apiType
        End Sub
    End Class

    ''' <summary>Description of a named record type exposed by an exported AXIOM function.</summary>
    Public NotInheritable Class AxiomApiRecord
        Public ReadOnly Property Name As String
        Public ReadOnly Property CName As String
        Public ReadOnly Property IsCRepr As Boolean
        Public ReadOnly Property Fields As IReadOnlyList(Of AxiomApiRecordField)

        Public Sub New(name As String, cName As String, isCRepr As Boolean, fields As IEnumerable(Of AxiomApiRecordField))
            Me.Name = name
            Me.CName = cName
            Me.IsCRepr = isCRepr
            Me.Fields = New List(Of AxiomApiRecordField)(fields).AsReadOnly()
        End Sub
    End Class
End Namespace
