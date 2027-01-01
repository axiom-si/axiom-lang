Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen.Models

    ''' <summary>Semantic type used during LLVM IR type inference and emission.</summary>
    Friend NotInheritable Class DataCtorInfo
        Public ReadOnly Property Name As String
        Public ReadOnly Property Tag As Integer
        Public ReadOnly Property FieldNames As IReadOnlyList(Of String)
        Public ReadOnly Property FieldTypes As List(Of AxType)

        Public Sub New(name As String, tag As Integer, fieldNames As IEnumerable(Of String), fieldTypes As IEnumerable(Of AxType))
            Me.Name = name
            Me.Tag = tag
            Me.FieldNames = New List(Of String)(fieldNames).AsReadOnly()
            Me.FieldTypes = New List(Of AxType)(fieldTypes)
        End Sub
    End Class

    Friend NotInheritable Class AxType
        Public Shared ReadOnly UnitType As New AxType(AxKind.Unit, IRType.Void)
        Public Shared ReadOnly BottomType As New AxType(AxKind.Bottom, IRType.Void)
        Public Shared ReadOnly BoolType As New AxType(AxKind.Bool, IRType.I1)
        Public Shared ReadOnly StrType As New AxType(AxKind.Str, IRType.Ptr)
        Public Shared ReadOnly CharType As New AxType(AxKind.CharValue, IRType.I32)
        Public Shared ReadOnly OrderingType As New AxType(AxKind.Ordering, IRType.I32)
        Public Shared ReadOnly BytesType As New AxType(AxKind.BytesValue, IRType.Ptr)
        Public Shared ReadOnly RatType As New AxType(AxKind.RatValue, IRType.I64)

        Public ReadOnly Property Kind As AxKind
        Public ReadOnly Property IRType As IRType
        Public ReadOnly Property ElementType As AxType
        Public ReadOnly Property ValueType As AxType
        Public ReadOnly Property LaneType As AxType
        Public ReadOnly Property LaneCount As Integer
        Public ReadOnly Property TupleElements As IReadOnlyList(Of AxType)
        Public ReadOnly Property RecordName As String
        Public ReadOnly Property RecordFieldNames As IReadOnlyList(Of String)
        Public ReadOnly Property FunctionParameters As IReadOnlyList(Of AxType)
        Public ReadOnly Property FunctionReturn As AxType
        Public ReadOnly Property HandleName As String
        Public ReadOnly Property IntegerTag As String
        Public ReadOnly Property DataConstructors As IReadOnlyList(Of DataCtorInfo)

        Private Sub New(kind As AxKind, irType As IRType,
                        Optional elementType As AxType = Nothing,
                        Optional laneType As AxType = Nothing,
                        Optional laneCount As Integer = 0,
                        Optional valueType As AxType = Nothing,
                        Optional tupleElements As IReadOnlyList(Of AxType) = Nothing,
                        Optional functionParameters As IReadOnlyList(Of AxType) = Nothing,
                        Optional functionReturn As AxType = Nothing,
                        Optional handleName As String = Nothing,
                        Optional recordName As String = Nothing,
                        Optional recordFieldNames As IReadOnlyList(Of String) = Nothing,
                        Optional integerTag As String = Nothing,
                        Optional dataConstructors As IReadOnlyList(Of DataCtorInfo) = Nothing)
            Me.Kind = kind
            Me.IRType = irType
            Me.ElementType = elementType
            Me.LaneType = laneType
            Me.LaneCount = laneCount
            Me.ValueType = valueType
            Me.TupleElements = tupleElements
            Me.RecordName = recordName
            Me.RecordFieldNames = recordFieldNames
            Me.FunctionParameters = functionParameters
            Me.FunctionReturn = functionReturn
            Me.HandleName = handleName
            Me.IntegerTag = integerTag
            Me.DataConstructors = dataConstructors
        End Sub

        Public Shared Function ArrayOf(elementType As AxType) As AxType
            Return New AxType(AxKind.ArrayValue, IRType.Ptr, elementType)
        End Function

        Public Shared Function VectorOf(laneType As AxType, count As Integer) As AxType
            If laneType Is Nothing Then Throw New ArgumentNullException(NameOf(laneType))
            Return New AxType(AxKind.VectorValue, IRType.Vector(laneType.IRType, count), Nothing, laneType, count)
        End Function

        Public Shared Function VecOf(elementType As AxType) As AxType
            Return New AxType(AxKind.VecValue, IRType.Ptr, elementType)
        End Function

        Public Shared Function OptOf(elementType As AxType) As AxType
            Return New AxType(AxKind.OptValue, IRType.Ptr, elementType)
        End Function

        Public Shared Function ResOf(okType As AxType, errType As AxType) As AxType
            Return New AxType(AxKind.ResValue, IRType.Ptr, okType, valueType:=errType)
        End Function

        Public Shared Function ListOf(elementType As AxType) As AxType
            Return New AxType(AxKind.ListValue, IRType.Ptr, elementType)
        End Function

        Public Shared Function SetOf(elementType As AxType) As AxType
            Return New AxType(AxKind.SetValue, IRType.Ptr, elementType)
        End Function

        Public Shared Function MapOf(keyType As AxType, valueType As AxType) As AxType
            Return New AxType(AxKind.MapValue, IRType.Ptr, keyType, valueType:=valueType)
        End Function

        Public Shared Function RefOf(elementType As AxType) As AxType
            Return New AxType(AxKind.RefValue, IRType.Ptr, elementType)
        End Function

        Public Shared Function TupleOf(elements As IEnumerable(Of AxType)) As AxType
            Dim list = New List(Of AxType)(elements).AsReadOnly()
            Return New AxType(AxKind.TupleValue, IRType.Ptr, tupleElements:=list)
        End Function

        Public Shared Function RecordOf(name As String, fieldNames As IEnumerable(Of String), fieldTypes As IEnumerable(Of AxType)) As AxType
            Dim list = New List(Of AxType)(fieldTypes).AsReadOnly()
            Dim names = New List(Of String)(fieldNames).AsReadOnly()
            Return New AxType(AxKind.RecordValue, IRType.Ptr, tupleElements:=list, recordName:=name, recordFieldNames:=names)
        End Function

        Public Shared Function DataOf(name As String, ctors As IEnumerable(Of DataCtorInfo)) As AxType
            Dim list = New List(Of DataCtorInfo)(ctors).AsReadOnly()
            Return New AxType(AxKind.DataValue, IRType.Ptr, recordName:=name, dataConstructors:=list)
        End Function
        Public ReadOnly Property IsData As Boolean
            Get
                Return Kind = AxKind.DataValue
            End Get
        End Property
        Public Function FindDataCtor(name As String) As DataCtorInfo
            If DataConstructors Is Nothing Then Return Nothing
            For Each c In DataConstructors
                If String.Equals(c.Name, name, StringComparison.Ordinal) Then Return c
            Next
            Return Nothing
        End Function

        Public Function FieldIndex(fieldName As String) As Integer
            If RecordFieldNames Is Nothing Then Return -1
            For i As Integer = 0 To RecordFieldNames.Count - 1
                If String.Equals(RecordFieldNames(i), fieldName, StringComparison.Ordinal) Then Return i
            Next
            Return -1
        End Function

        Public Shared Function FunctionOf(parameterTypes As IEnumerable(Of AxType), returnType As AxType) As AxType
            Dim list = New List(Of AxType)(parameterTypes).AsReadOnly()
            Return New AxType(AxKind.FunctionValue, IRType.Ptr, functionParameters:=list, functionReturn:=returnType)
        End Function

        Public Shared Function HandleOf(name As String, Optional elementType As AxType = Nothing, Optional valueType As AxType = Nothing) As AxType
            Return New AxType(AxKind.HandleValue, IRType.Ptr, elementType, valueType:=valueType, handleName:=name)
        End Function

        Public Shared Function IntegerType(irType As IRType, Optional integerTag As String = Nothing) As AxType
            If integerTag Is Nothing Then
                integerTag = If(irType.BitWidth = 64, "Int", "I" & irType.BitWidth.ToString())
            End If
            Return New AxType(AxKind.IntValue, irType, integerTag:=integerTag)
        End Function

        ''' <summary>True for I8..I64/U8..U64 (fixed-width, overflow-checked), false for arbitrary-precision Int.</summary>
        Public ReadOnly Property IsFixedWidthInteger As Boolean
            Get
                Return Kind = AxKind.IntValue AndAlso IntegerTag IsNot Nothing AndAlso
                       Not String.Equals(IntegerTag, "Int", StringComparison.Ordinal)
            End Get
        End Property

        Public ReadOnly Property IsUnsignedInteger As Boolean
            Get
                Return Kind = AxKind.IntValue AndAlso IntegerTag IsNot Nothing AndAlso
                       IntegerTag.StartsWith("U", StringComparison.Ordinal)
            End Get
        End Property

        Public Shared Function FloatType(irType As IRType) As AxType
            Return New AxType(AxKind.Float, irType)
        End Function

        Public ReadOnly Property IsBottom As Boolean
            Get
                Return Kind = AxKind.Bottom
            End Get
        End Property

        Public ReadOnly Property IsUnit As Boolean
            Get
                Return Kind = AxKind.Unit
            End Get
        End Property

        Public ReadOnly Property IsVoid As Boolean
            Get
                Return Kind = AxKind.Unit OrElse Kind = AxKind.Bottom
            End Get
        End Property

        Public ReadOnly Property IsInteger As Boolean
            Get
                Return Kind = AxKind.IntValue
            End Get
        End Property

        Public ReadOnly Property IsBool As Boolean
            Get
                Return Kind = AxKind.Bool
            End Get
        End Property

        Public ReadOnly Property IsFloat As Boolean
            Get
                Return Kind = AxKind.Float
            End Get
        End Property

        Public ReadOnly Property IsRat As Boolean
            Get
                Return Kind = AxKind.RatValue
            End Get
        End Property

        Public ReadOnly Property IsStr As Boolean
            Get
                Return Kind = AxKind.Str
            End Get
        End Property

        Public ReadOnly Property IsArray As Boolean
            Get
                Return Kind = AxKind.ArrayValue
            End Get
        End Property

        ''' <summary>True for fixed-width SIMD vector values (including Bool-lane masks).</summary>
        Public ReadOnly Property IsVector As Boolean
            Get
                Return Kind = AxKind.VectorValue
            End Get
        End Property

        ''' <summary>True for a SIMD vector whose lanes are Bool (LLVM <c>&lt;N x i1&gt;</c>), i.e. the result of a vector comparison.</summary>
        Public ReadOnly Property IsMask As Boolean
            Get
                Return Kind = AxKind.VectorValue AndAlso LaneType IsNot Nothing AndAlso LaneType.IsBool
            End Get
        End Property

        ''' <summary>True for a SIMD vector whose lanes are numeric (IntValue or Float).</summary>
        Public ReadOnly Property IsVectorNumeric As Boolean
            Get
                Return Kind = AxKind.VectorValue AndAlso LaneType IsNot Nothing AndAlso LaneType.IsNumeric
            End Get
        End Property

        ''' <summary>True when this is either a scalar float or a float-lane SIMD vector.</summary>
        Public ReadOnly Property IsFloatLane As Boolean
            Get
                Return IsFloat OrElse (IsVector AndAlso LaneType IsNot Nothing AndAlso LaneType.IsFloat)
            End Get
        End Property

        Public ReadOnly Property IsNumeric As Boolean
            Get
                Return Kind = AxKind.IntValue OrElse Kind = AxKind.Float OrElse Kind = AxKind.RatValue
            End Get
        End Property

        Public ReadOnly Property IsChar As Boolean
            Get
                Return Kind = AxKind.CharValue
            End Get
        End Property

        Public ReadOnly Property IsOrdering As Boolean
            Get
                Return Kind = AxKind.Ordering
            End Get
        End Property

        Public ReadOnly Property IsVec As Boolean
            Get
                Return Kind = AxKind.VecValue
            End Get
        End Property

        Public ReadOnly Property IsOpt As Boolean
            Get
                Return Kind = AxKind.OptValue
            End Get
        End Property

        Public ReadOnly Property IsRes As Boolean
            Get
                Return Kind = AxKind.ResValue
            End Get
        End Property

        Public ReadOnly Property IsList As Boolean
            Get
                Return Kind = AxKind.ListValue
            End Get
        End Property

        Public ReadOnly Property IsSet As Boolean
            Get
                Return Kind = AxKind.SetValue
            End Get
        End Property

        Public ReadOnly Property IsMap As Boolean
            Get
                Return Kind = AxKind.MapValue
            End Get
        End Property

        Public ReadOnly Property IsRef As Boolean
            Get
                Return Kind = AxKind.RefValue
            End Get
        End Property

        Public ReadOnly Property IsTuple As Boolean
            Get
                Return Kind = AxKind.TupleValue
            End Get
        End Property

        Public ReadOnly Property IsRecord As Boolean
            Get
                Return Kind = AxKind.RecordValue
            End Get
        End Property

        Public ReadOnly Property IsFunction As Boolean
            Get
                Return Kind = AxKind.FunctionValue
            End Get
        End Property

        Public ReadOnly Property IsHandle As Boolean
            Get
                Return Kind = AxKind.HandleValue
            End Get
        End Property

        Public ReadOnly Property IsBytes As Boolean
            Get
                Return Kind = AxKind.BytesValue
            End Get
        End Property

        ''' <summary>True for heap/runtime handle pointer values.</summary>
        Public ReadOnly Property IsRuntimePointer As Boolean
            Get
                Return Kind = AxKind.VecValue OrElse Kind = AxKind.OptValue OrElse Kind = AxKind.ResValue OrElse
                       Kind = AxKind.ListValue OrElse Kind = AxKind.SetValue OrElse Kind = AxKind.MapValue OrElse
                       Kind = AxKind.RefValue OrElse Kind = AxKind.TupleValue OrElse Kind = AxKind.RecordValue OrElse Kind = AxKind.DataValue OrElse Kind = AxKind.FunctionValue OrElse
                       Kind = AxKind.HandleValue OrElse Kind = AxKind.BytesValue
            End Get
        End Property

        Public Function SameAs(other As AxType) As Boolean
            If other Is Nothing Then Return False
            If ReferenceEquals(Me, other) Then Return True
            If Kind <> other.Kind Then Return False
            Select Case Kind
                Case AxKind.IntValue, AxKind.Float
                    Return String.Equals(IRType.ToString(), other.IRType.ToString(), StringComparison.Ordinal)
                Case AxKind.RatValue
                    Return True
                Case AxKind.ArrayValue, AxKind.VecValue, AxKind.OptValue, AxKind.ListValue, AxKind.SetValue, AxKind.RefValue
                    Return ElementType IsNot Nothing AndAlso other.ElementType IsNot Nothing AndAlso ElementType.SameAs(other.ElementType)
                Case AxKind.VectorValue
                    Return LaneCount = other.LaneCount AndAlso LaneType IsNot Nothing AndAlso other.LaneType IsNot Nothing AndAlso LaneType.SameAs(other.LaneType)
                Case AxKind.ResValue, AxKind.MapValue
                    Return ElementType IsNot Nothing AndAlso other.ElementType IsNot Nothing AndAlso ElementType.SameAs(other.ElementType) AndAlso
                           ValueType IsNot Nothing AndAlso other.ValueType IsNot Nothing AndAlso ValueType.SameAs(other.ValueType)
                Case AxKind.TupleValue, AxKind.RecordValue
                    If Kind = AxKind.RecordValue AndAlso Not String.Equals(RecordName, other.RecordName, StringComparison.Ordinal) Then Return False
                    If TupleElements Is Nothing OrElse other.TupleElements Is Nothing Then Return False
                    If TupleElements.Count <> other.TupleElements.Count Then Return False
                    For i As Integer = 0 To TupleElements.Count - 1
                        If Not TupleElements(i).SameAs(other.TupleElements(i)) Then Return False
                    Next
                    Return True
                Case AxKind.DataValue
                    If Not String.Equals(RecordName, other.RecordName, StringComparison.Ordinal) Then Return False
                    If DataConstructors Is Nothing OrElse other.DataConstructors Is Nothing Then Return False
                    If DataConstructors.Count <> other.DataConstructors.Count Then Return False
                    For i As Integer = 0 To DataConstructors.Count - 1
                        Dim ca = DataConstructors(i), cb = other.DataConstructors(i)
                        If Not String.Equals(ca.Name, cb.Name, StringComparison.Ordinal) Then Return False
                        If ca.FieldTypes.Count <> cb.FieldTypes.Count Then Return False
                        For j As Integer = 0 To ca.FieldTypes.Count - 1
                            If Not ca.FieldTypes(j).SameAs(cb.FieldTypes(j)) Then Return False
                        Next
                    Next
                    Return True
                Case AxKind.FunctionValue
                    If FunctionParameters Is Nothing OrElse other.FunctionParameters Is Nothing Then Return False
                    If FunctionParameters.Count <> other.FunctionParameters.Count Then Return False
                    For i As Integer = 0 To FunctionParameters.Count - 1
                        If Not FunctionParameters(i).SameAs(other.FunctionParameters(i)) Then Return False
                    Next
                    If FunctionReturn Is Nothing OrElse other.FunctionReturn Is Nothing Then Return False
                    Return FunctionReturn.SameAs(other.FunctionReturn)
                Case AxKind.HandleValue
                    If Not String.Equals(HandleName, other.HandleName, StringComparison.Ordinal) Then Return False
                    If (ElementType Is Nothing) <> (other.ElementType Is Nothing) Then Return False
                    If ElementType IsNot Nothing AndAlso Not ElementType.SameAs(other.ElementType) Then Return False
                    Return True
                Case Else
                    Return True
            End Select
        End Function

        Public Function Describe() As String
            Select Case Kind
                Case AxKind.Unit
                    Return "Unit"
                Case AxKind.Bottom
                    Return "<unreachable>"
                Case AxKind.Bool
                    Return "Bool"
                Case AxKind.Str
                    Return "Str"
                Case AxKind.CharValue
                    Return "Char"
                Case AxKind.Ordering
                    Return "Ordering"
                Case AxKind.BytesValue
                    Return "Bytes"
                Case AxKind.ArrayValue
                    Return "Arr " & If(ElementType Is Nothing, "?", ElementType.Describe())
                Case AxKind.VecValue
                    Return "Vec " & If(ElementType Is Nothing, "?", ElementType.Describe())
                Case AxKind.OptValue
                    Return "(Opt " & If(ElementType Is Nothing, "?", ElementType.Describe()) & ")"
                Case AxKind.ResValue
                    Return "(Res " & If(ElementType Is Nothing, "?", ElementType.Describe()) & " " & If(ValueType Is Nothing, "?", ValueType.Describe()) & ")"
                Case AxKind.ListValue
                    Return "(List " & If(ElementType Is Nothing, "?", ElementType.Describe()) & ")"
                Case AxKind.SetValue
                    Return "(Set " & If(ElementType Is Nothing, "?", ElementType.Describe()) & ")"
                Case AxKind.MapValue
                    Return "(Map " & If(ElementType Is Nothing, "?", ElementType.Describe()) & " " & If(ValueType Is Nothing, "?", ValueType.Describe()) & ")"
                Case AxKind.RefValue
                    Return "(Ref " & If(ElementType Is Nothing, "?", ElementType.Describe()) & ")"
                Case AxKind.TupleValue
                    Dim parts = TupleElements.Select(Function(t) t.Describe())
                    Return "(Tuple " & String.Join(" ", parts) & ")"
                Case AxKind.RecordValue, AxKind.DataValue
                    Return If(String.IsNullOrEmpty(RecordName), "Record", RecordName)
                Case AxKind.FunctionValue
                    Dim ps = If(FunctionParameters Is Nothing, Enumerable.Empty(Of String)(), FunctionParameters.Select(Function(t) t.Describe()))
                    Return "(-> " & String.Join(" ", ps) & " " & If(FunctionReturn Is Nothing, "?", FunctionReturn.Describe()) & ")"
                Case AxKind.HandleValue
                    If ElementType IsNot Nothing Then Return "(" & If(HandleName, "Handle") & " " & ElementType.Describe() & ")"
                    Return If(HandleName, "Handle")
                Case AxKind.VectorValue
                    Return "V" & LaneCount.ToString() & " " & If(LaneType Is Nothing, "?", LaneType.Describe())
                Case AxKind.Float
                    Return If(IRType.Kind = IRTypeKind.Float32, "F32", "F64")
                Case AxKind.RatValue
                    Return "Rat"
                Case AxKind.IntValue
                    Return "Int" & IRType.BitWidth.ToString()
                Case Else
                    Return Kind.ToString()
            End Select
        End Function
    End Class

End Namespace