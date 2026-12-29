Imports Axiom.Syntax

Namespace CodeGen.Models

    Public NotInheritable Class AxiomApiParameter
        Public ReadOnly Property Name As String
        Public ReadOnly Property Type As AxiomApiType
        ''' <summary>C/C++ ABI type used in generated headers (e.g. int64_t, double*, void*, const char*).</summary>
        Public ReadOnly Property CAbiType As String
        Public ReadOnly Property Record As AxiomApiRecord

        Public Sub New(name As String, type As AxiomApiType)
            Me.New(name, type, Nothing, Nothing)
        End Sub

        Public Sub New(name As String, type As AxiomApiType, cAbiType As String)
            Me.New(name, type, cAbiType, Nothing)
        End Sub

        Public Sub New(name As String, type As AxiomApiType, cAbiType As String, record As AxiomApiRecord)
            Me.Name = name
            Me.Type = type
            Me.CAbiType = If(cAbiType, String.Empty)
            Me.Record = record
        End Sub
    End Class

    Public NotInheritable Class AxiomApiFunction
        Public ReadOnly Property Name As String
        Public ReadOnly Property SymbolName As String
        Public ReadOnly Property ReturnType As AxiomApiType
        Public ReadOnly Property Parameters As IReadOnlyList(Of AxiomApiParameter)
        ''' <summary>C/C++ ABI return type used in generated headers (e.g. void, double, void*, const char*).</summary>
        Public ReadOnly Property CReturnType As String
        Public ReadOnly Property ReturnRecord As AxiomApiRecord

        Public Sub New(name As String, symbolName As String, returnType As AxiomApiType, parameters As IEnumerable(Of AxiomApiParameter))
            Me.New(name, symbolName, returnType, parameters, Nothing, Nothing)
        End Sub

        Public Sub New(name As String, symbolName As String, returnType As AxiomApiType, parameters As IEnumerable(Of AxiomApiParameter), cReturnType As String)
            Me.New(name, symbolName, returnType, parameters, cReturnType, Nothing)
        End Sub

        Public Sub New(name As String, symbolName As String, returnType As AxiomApiType, parameters As IEnumerable(Of AxiomApiParameter), cReturnType As String, returnRecord As AxiomApiRecord)
            Me.Name = name
            Me.SymbolName = symbolName
            Me.ReturnType = returnType
            Me.Parameters = New List(Of AxiomApiParameter)(If(parameters, Enumerable.Empty(Of AxiomApiParameter)())).AsReadOnly()
            Me.CReturnType = If(cReturnType, String.Empty)
            Me.ReturnRecord = returnRecord
        End Sub
    End Class

    Friend NotInheritable Class FunctionSignature
        Public Property Name As String
        Public Property IRName As String
        Public Property ReturnType As AxType
        Public Property ParameterTypes As New List(Of AxType)()
        Public Property Declaration As DefnDeclaration
        Public Property IsExported As Boolean
        ''' <summary>True for functions imported from a referenced static AXIOM library (declared, not defined here).</summary>
        Public Property IsExternal As Boolean
    End Class

End Namespace