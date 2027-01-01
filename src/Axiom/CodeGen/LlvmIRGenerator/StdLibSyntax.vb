Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen

    ''' <summary>Lowering for collection literals, iterables, constructors, indexing/mutation and match.</summary>
    Friend Partial Class LlvmIRGenerator

        ' -----------------------------------------------------------------
        ' Collection literals - inference
        ' -----------------------------------------------------------------

        Friend Function InferVecLiteral(expr As VecLiteralExprNode, expected As AxType, scope As InferScope) As AxType
            Dim elemType As AxType = If(expected IsNot Nothing AndAlso expected.IsVec, expected.ElementType, Nothing)
            For Each item In expr.Items
                If elemType Is Nothing Then
                    elemType = InferExpr(item, scope)
                Else
                    InferExprExpected(item, elemType, scope, "vector literal element")
                End If
                If elemType.IsVoid OrElse elemType.IsBottom Then
                    Fail(item.Span, DiagnosticCodes.IRTypeMismatch, "vector literal elements must be values", Nothing)
                End If
                If elemType.IsVector Then
                    Fail(item.Span, DiagnosticCodes.IRUnsupported, "SIMD vectors cannot be stored inside (Vec T)", Nothing)
                End If
            Next
            If elemType Is Nothing Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the element type of an empty vector literal []",
                     "annotate the binding, e.g. (let ((xs (Vec Int) [])) ...)")
            End If
            Return AxType.VecOf(elemType)
        End Function

        Friend Function InferMapLiteral(expr As MapLiteralExprNode, expected As AxType, scope As InferScope) As AxType
            Dim keyType As AxType = If(expected IsNot Nothing AndAlso expected.IsMap, expected.ElementType, Nothing)
            Dim valType As AxType = If(expected IsNot Nothing AndAlso expected.IsMap, expected.ValueType, Nothing)
            For Each entry In expr.Entries
                If keyType Is Nothing Then
                    keyType = InferExpr(entry.Key, scope)
                Else
                    InferExprExpected(entry.Key, keyType, scope, "map literal key")
                End If
                If valType Is Nothing Then
                    valType = InferExpr(entry.Value, scope)
                Else
                    InferExprExpected(entry.Value, valType, scope, "map literal value")
                End If
                If keyType.IsVoid OrElse valType.IsVoid Then
                    Fail(entry.Span, DiagnosticCodes.IRTypeMismatch, "map literal keys and values must be values", Nothing)
                End If
            Next
            If keyType Is Nothing OrElse valType Is Nothing Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the type of an empty map literal {}",
                     "annotate the binding, e.g. (let ((m (Map Int Str) {})) ...)")
            End If
            EnsureStdComparable(keyType, expr.Span, "map key")
            Return AxType.MapOf(keyType, valType)
        End Function

        Friend Function InferSetLiteral(expr As SetLiteralExprNode, expected As AxType, scope As InferScope) As AxType
            Dim elemType As AxType = If(expected IsNot Nothing AndAlso expected.IsSet, expected.ElementType, Nothing)
            For Each item In expr.Items
                If elemType Is Nothing Then
                    elemType = InferExpr(item, scope)
                Else
                    InferExprExpected(item, elemType, scope, "set literal element")
                End If
            Next
            If elemType Is Nothing Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the element type of an empty set literal #{}",
                     "annotate the binding, e.g. (let ((s (Set Int) #{})) ...)")
            End If
            EnsureStdComparable(elemType, expr.Span, "set element")
            Return AxType.SetOf(elemType)
        End Function

        ' -----------------------------------------------------------------
        ' Constructors - inference
        ' -----------------------------------------------------------------

        Friend Function InferBuiltinConstructorCall(ctorName As String, expr As CallExprNode, scope As InferScope) As AxType
            If _recordDecls.ContainsKey(ctorName) Then Return InferRecordConstructor(ctorName, expr, scope)
            If _dataConstructors.ContainsKey(ctorName) AndAlso Not IsBuiltinConstructorName(ctorName) Then
                Return InferDataCtor(ctorName, expr, scope, Nothing)
            End If
            Select Case ctorName
                Case "Some"
                    If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Some requires exactly one argument", Nothing)
                    Dim t = InferExpr(expr.Arguments(0), scope)
                    If t.IsVoid OrElse t.IsVector Then Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, "Some argument must be a value type", Nothing)
                    Return AxType.OptOf(t)
                Case "Cons"
                    If expr.Arguments.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Cons requires exactly two arguments (head tail)", Nothing)
                    Dim headT = InferExpr(expr.Arguments(0), scope)
                    Dim tailT = InferExprExpected(expr.Arguments(1), AxType.ListOf(headT), scope, "Cons tail")
                    Return AxType.ListOf(headT)
                Case "Ok", "Err"
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the full (Res T E) type of (" & ctorName & " ...) without context",
                         "annotate the binding or pass it where (Res T E) is expected")
                    Return AxType.BottomType
                Case "None", "Nil"
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, ctorName & " is a value, not a function; use it without parentheses", Nothing)
                    Return AxType.BottomType
                Case Else
                    Fail(expr.Span, DiagnosticCodes.IRUnsupported, "unsupported constructor '" & ctorName & "'", Nothing)
                    Return AxType.BottomType
            End Select
        End Function

        Friend Function InferBuiltinConstructorCallExpected(ctorName As String, expr As CallExprNode, expected As AxType, scope As InferScope) As AxType
            If expected IsNot Nothing AndAlso expected.IsData AndAlso expected.FindDataCtor(ctorName) IsNot Nothing Then
                Return InferDataCtor(ctorName, expr, scope, expected)
            End If
            If _recordDecls.ContainsKey(ctorName) Then
                If expected IsNot Nothing AndAlso expected.IsRecord AndAlso String.Equals(expected.RecordName, ctorName, StringComparison.Ordinal) Then
                    If expr.Arguments.Count <> expected.TupleElements.Count Then
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                             "record '" & ctorName & "' expects " & expected.TupleElements.Count & " field argument(s), found " & expr.Arguments.Count,
                             "pass fields in declaration order: " & String.Join(", ", expected.RecordFieldNames))
                    End If
                    For i As Integer = 0 To expr.Arguments.Count - 1
                        InferExprExpected(expr.Arguments(i), expected.TupleElements(i), scope, "field '" & expected.RecordFieldNames(i) & "' of record '" & ctorName & "'")
                    Next
                    _exprTypes(expr) = expected
                    Return expected
                End If
                Dim t = InferRecordConstructor(ctorName, expr, scope)
                _exprTypes(expr) = t
                Return t
            End If
            Select Case ctorName
                Case "Some"
                    If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Some requires exactly one argument", Nothing)
                    If expected.IsOpt Then
                        InferExprExpected(expr.Arguments(0), expected.ElementType, scope, "Some payload")
                        _exprTypes(expr) = expected
                        Return expected
                    End If
                Case "Ok"
                    If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Ok requires exactly one argument", Nothing)
                    If expected.IsRes Then
                        InferExprExpected(expr.Arguments(0), expected.ElementType, scope, "Ok payload")
                        _exprTypes(expr) = expected
                        Return expected
                    End If
                Case "Err"
                    If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Err requires exactly one argument", Nothing)
                    If expected.IsRes Then
                        InferExprExpected(expr.Arguments(0), expected.ValueType, scope, "Err payload")
                        _exprTypes(expr) = expected
                        Return expected
                    End If
                Case "Cons"
                    If expr.Arguments.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Cons requires exactly two arguments (head tail)", Nothing)
                    If expected.IsList Then
                        InferExprExpected(expr.Arguments(0), expected.ElementType, scope, "Cons head")
                        InferExprExpected(expr.Arguments(1), expected, scope, "Cons tail")
                        _exprTypes(expr) = expected
                        Return expected
                    End If
            End Select
            Return InferBuiltinConstructorCall(ctorName, expr, scope)
        End Function

        ' -----------------------------------------------------------------
        ' Emission: literals, constructors, names
        ' -----------------------------------------------------------------

        Friend Function EmitStdLiteral(ctx As FunctionContext, expr As ExprNode) As IRValue
            Dim cl = TryCast(expr, CharLiteralExprNode)
            If cl IsNot Nothing Then Return IRConstant.Int(cl.CodePoint, 32)
            Return Nothing
        End Function

        Friend Function EmitStdNameExpr(ctx As FunctionContext, expr As NameExprNode) As IRValue
            Dim polyValClone As FnExprNode = Nothing
            If _polyValueClones.TryGetValue(expr, polyValClone) Then
                Return EmitFnExpr(ctx, polyValClone)
            End If
            Dim lookupName = expr.Text
            If expr.Kind = IdentifierKind.Qualified AndAlso Not String.IsNullOrEmpty(expr.MemberName) Then lookupName = expr.MemberName
            If expr.Kind <> IdentifierKind.TypeOrConstructor Then
                Dim target As String = Nothing
                If _exprFunctionTargets.TryGetValue(expr, target) Then Return GetValueClosure(ctx, target)
            End If
            If expr.Kind = IdentifierKind.ValueIdentifier OrElse expr.Kind = IdentifierKind.Qualified Then
                Dim slot = ctx.LookupVariable(lookupName)
                If slot IsNot Nothing Then Return EmitLoad(ctx, slot.Slot, slot.ValueType.IRType)
                Dim g As GlobalBinding = Nothing
                If _globals.TryGetValue(lookupName, g) Then Return EmitLoad(ctx, New IRGlobalRef(g.IRName), g.ValueType.IRType)
                Dim target As String = Nothing
                If _exprFunctionTargets.TryGetValue(expr, target) Then
                    Return GetValueClosure(ctx, target)
                End If
                Select Case lookupName
                    Case "pi" : Return FloatConstant(Math.PI, IRType.Double)
                    Case "inf" : Return New IRConstant(IRType.Double, "0x7FF0000000000000")
                    Case "nan" : Return New IRConstant(IRType.Double, "0x7FF8000000000000")
                End Select
                Fail(expr.Span, DiagnosticCodes.IRUndefinedName, "undefined variable '" & expr.Text & "'", Nothing)
            End If
            If expr.Kind = IdentifierKind.TypeOrConstructor Then
                If _dataConstructors.ContainsKey(expr.Text) Then
                    Dim dtv = TypeOfExpr(expr)
                    If dtv IsNot Nothing AndAlso dtv.IsData Then
                        Dim dcv2 = dtv.FindDataCtor(expr.Text)
                        If dcv2 IsNot Nothing AndAlso dcv2.FieldTypes.Count = 0 Then
                            Dim tv2 = CallRuntime(ctx, "axm_tuple_new", IRType.Ptr, IRConstant.Int(1, 64))
                            CallRuntimeVoid(ctx, "axm_tuple_set", tv2, IRConstant.Int(0, 64), IRConstant.Int(dcv2.Tag, 64))
                            Return tv2
                        End If
                    End If
                End If
                Select Case expr.Text
                    Case "None"
                        Return IRConstant.NullPtr()
                    Case "Nil"
                        Return IRConstant.NullPtr()
                    Case "Lt"
                        Return IRConstant.Int(0, 32)
                    Case "Eq"
                        Return IRConstant.Int(1, 32)
                    Case "Gt"
                        Return IRConstant.Int(2, 32)
                End Select
            End If
            Fail(expr.Span, DiagnosticCodes.IRUnsupported, "cannot emit value expression '" & expr.Text & "'", Nothing)
            Return Nothing
        End Function

        Friend Function EmitStdConstructorCall(ctx As FunctionContext, ctorName As String, callExpr As CallExprNode) As IRValue
            Dim dtCall = TypeOfExpr(callExpr)
            If dtCall IsNot Nothing AndAlso dtCall.IsData Then
                Dim dcCall = dtCall.FindDataCtor(ctorName)
                If dcCall Is Nothing Then Fail(callExpr.Span, DiagnosticCodes.IRTypeMismatch, "data type '" & dtCall.Describe() & "' has no constructor '" & ctorName & "'", Nothing)
                Dim dargs = EvalArgs(ctx, callExpr)
                Dim dtup = CallRuntime(ctx, "axm_tuple_new", IRType.Ptr, IRConstant.Int(dargs.Count + 1, 64))
                CallRuntimeVoid(ctx, "axm_tuple_set", dtup, IRConstant.Int(0, 64), IRConstant.Int(dcCall.Tag, 64))
                For i As Integer = 0 To dargs.Count - 1
                    Dim dw = EmitToWord(ctx, dargs(i), dcCall.FieldTypes(i))
                    CallRuntimeVoid(ctx, "axm_tuple_set", dtup, IRConstant.Int(i + 1, 64), dw)
                Next
                Return dtup
            End If
            If _recordDecls.ContainsKey(ctorName) Then
                Dim args = EvalArgs(ctx, callExpr)
                Dim tup = CallRuntime(ctx, "axm_tuple_new", IRType.Ptr, IRConstant.Int(args.Count, 64))
                For i As Integer = 0 To args.Count - 1
                    Dim w = EmitToWord(ctx, args(i), TypeOfExpr(callExpr.Arguments(i)))
                    CallRuntimeVoid(ctx, "axm_tuple_set", tup, IRConstant.Int(i, 64), w)
                Next
                Return tup
            End If
            Select Case ctorName
                Case "Some"
                    Dim v = EmitExpr(ctx, callExpr.Arguments(0))
                    Dim w = EmitToWord(ctx, v, TypeOfExpr(callExpr.Arguments(0)))
                    Return CallRuntime(ctx, "axm_opt_some", IRType.Ptr, w)
                Case "Ok"
                    Dim v = EmitExpr(ctx, callExpr.Arguments(0))
                    Dim w = EmitToWord(ctx, v, TypeOfExpr(callExpr.Arguments(0)))
                    Return CallRuntime(ctx, "axm_res_ok", IRType.Ptr, w)
                Case "Err"
                    Dim v = EmitExpr(ctx, callExpr.Arguments(0))
                    Dim w = EmitToWord(ctx, v, TypeOfExpr(callExpr.Arguments(0)))
                    Return CallRuntime(ctx, "axm_res_err", IRType.Ptr, w)
                Case "Cons"
                    Dim hv = EmitExpr(ctx, callExpr.Arguments(0))
                    Dim hw = EmitToWord(ctx, hv, TypeOfExpr(callExpr.Arguments(0)))
                    Dim tv = EmitExpr(ctx, callExpr.Arguments(1))
                    Dim tailPtr = If(tv Is Nothing, CType(IRConstant.NullPtr(), IRValue), tv)
                    Return CallRuntime(ctx, "axm_list_cons", IRType.Ptr, hw, tailPtr)
            End Select
            Fail(callExpr.Span, DiagnosticCodes.IRUnsupported, "unsupported constructor '" & ctorName & "'", Nothing)
            Return Nothing
        End Function

        Friend Function EmitVecLiteral(ctx As FunctionContext, expr As VecLiteralExprNode) As IRValue
            Dim vecType = TypeOfExpr(expr)
            Dim elem = vecType.ElementType
            Dim v = CallRuntime(ctx, "axm_vec_new", IRType.Ptr, IRConstant.Int(0, 64))
            For Each item In expr.Items
                Dim iv = EmitExpr(ctx, item)
                Dim w = EmitToWord(ctx, iv, elem)
                CallRuntimeVoid(ctx, "axm_vec_push", v, w)
            Next
            Return v
        End Function

        Friend Function EmitMapLiteral(ctx As FunctionContext, expr As MapLiteralExprNode) As IRValue
            Dim mapType = TypeOfExpr(expr)
            Dim cmpClos = EmitComparatorClosure(ctx, mapType.ElementType)
            Dim m = CallRuntime(ctx, "axm_map_new", IRType.Ptr, cmpClos)
            For Each entry In expr.Entries
                Dim kv = EmitExpr(ctx, entry.Key)
                Dim kw = EmitToWord(ctx, kv, mapType.ElementType)
                Dim vv = EmitExpr(ctx, entry.Value)
                Dim vw = EmitToWord(ctx, vv, mapType.ValueType)
                CallRuntimeVoid(ctx, "axm_map_set", m, kw, vw)
            Next
            Return m
        End Function

        Friend Function EmitSetLiteral(ctx As FunctionContext, expr As SetLiteralExprNode) As IRValue
            Dim setType = TypeOfExpr(expr)
            Dim cmpClos = EmitComparatorClosure(ctx, setType.ElementType)
            Dim s = CallRuntime(ctx, "axm_set_new", IRType.Ptr, cmpClos)
            For Each item In expr.Items
                Dim iv = EmitExpr(ctx, item)
                Dim w = EmitToWord(ctx, iv, setType.ElementType)
                CallRuntimeVoid(ctx, "axm_set_insert", s, w)
            Next
            Return s
        End Function

        ' -----------------------------------------------------------------
        ' Iteration: for / for_collect over Vec, List, Set, Map (and range -> Vec)
        ' -----------------------------------------------------------------

        Friend Sub EmitIterableLoop(ctx As FunctionContext, collection As ExprNode, pattern As PatternNode, bodyAction As Action)
            Dim collType = TypeOfExpr(collection)
            Dim collValue = EmitExpr(ctx, collection)
            If collValue Is Nothing Then
                Fail(collection.Span, DiagnosticCodes.IRTypeMismatch, "iterable expression produced no value", Nothing)
            End If
            ctx.PushScope()
            If collType.IsList Then
                Dim elemType = collType.ElementType
                Dim curSlot = EmitAlloca(ctx, IRType.Ptr, "it")
                EmitStore(ctx, curSlot, IRType.Ptr, collValue)
                Dim header = NewBlock(ctx, "list_hdr")
                Dim body = NewBlock(ctx, "list_body")
                Dim exitB = NewBlock(ctx, "list_exit")
                EmitBr(ctx, header.Label)
                SwitchBlock(ctx, header)
                Dim cur = EmitLoad(ctx, curSlot, IRType.Ptr)
                Dim isNil = EmitCompare(ctx, IRCompareOp.EQ, cur, IRConstant.NullPtr(), IRType.Ptr)
                EmitCondBr(ctx, isNil, exitB.Label, body.Label)
                SwitchBlock(ctx, body)
                Dim headWord = CallRuntime(ctx, "axm_list_head", IRType.I64, cur)
                BindEmitPattern(ctx, pattern, elemType, headWord)
                bodyAction()
                If Not ctx.BlockTerminated Then
                    Dim tail = CallRuntime(ctx, "axm_list_tail", IRType.Ptr, cur)
                    EmitStore(ctx, curSlot, IRType.Ptr, tail)
                    EmitBr(ctx, header.Label)
                End If
                SwitchBlock(ctx, exitB)
                ctx.PopScope()
                Return
            End If

            Dim elemT As AxType
            Dim lenFn As String
            Dim atFn As String
            If collType.IsVec Then
                elemT = collType.ElementType : lenFn = "axm_vec_len" : atFn = "axm_vec_at"
            ElseIf collType.IsSet Then
                elemT = collType.ElementType : lenFn = "axm_set_len" : atFn = "axm_set_at"
            ElseIf collType.IsMap Then
                elemT = AxType.TupleOf(New AxType() {collType.ElementType, collType.ValueType})
                lenFn = "axm_map_len" : atFn = Nothing
            Else
                Fail(collection.Span, DiagnosticCodes.IRUnsupported, "cannot iterate over " & collType.Describe(), Nothing)
                elemT = AxType.BottomType
                lenFn = ""
                atFn = Nothing
            End If
            Dim collSlot = EmitAlloca(ctx, IRType.Ptr, "coll")
            EmitStore(ctx, collSlot, IRType.Ptr, collValue)
            Dim len = CallRuntime(ctx, lenFn, IRType.I64, collValue)
            Dim idxSlot = EmitAlloca(ctx, IRType.I64, "idx")
            EmitStore(ctx, idxSlot, IRType.I64, IRConstant.Int(0, 64))
            Dim header2 = NewBlock(ctx, "iter_hdr")
            Dim body2 = NewBlock(ctx, "iter_body")
            Dim exit2 = NewBlock(ctx, "iter_exit")
            EmitBr(ctx, header2.Label)
            SwitchBlock(ctx, header2)
            Dim iVal = EmitLoad(ctx, idxSlot, IRType.I64)
            Dim cond = EmitCompare(ctx, IRCompareOp.SLT, iVal, len, IRType.I64)
            EmitCondBr(ctx, cond, body2.Label, exit2.Label)
            SwitchBlock(ctx, body2)
            Dim cVal = EmitLoad(ctx, collSlot, IRType.Ptr)
            Dim elemWord As IRValue
            If collType.IsMap Then
                If elemT.TupleElements(0).IsNumeric OrElse elemT.TupleElements(0).IsStr OrElse elemT.TupleElements(0).IsBool OrElse elemT.TupleElements(0).IsChar OrElse elemT.TupleElements(0).IsOrdering OrElse elemT.TupleElements(0).IsRuntimePointer Then
                    ' build tuple( key, value )
                    Dim kWord = CallRuntime(ctx, "axm_map_key_at", IRType.I64, cVal, iVal)
                    Dim vWord = CallRuntime(ctx, "axm_map_val_at", IRType.I64, cVal, iVal)
                    Dim tup = CallRuntime(ctx, "axm_tuple_new", IRType.Ptr, IRConstant.Int(2, 64))
                    CallRuntimeVoid(ctx, "axm_tuple_set", tup, IRConstant.Int(0, 64), kWord)
                    CallRuntimeVoid(ctx, "axm_tuple_set", tup, IRConstant.Int(1, 64), vWord)
                    elemWord = EmitPtrWord(ctx, tup)
                Else
                    Fail(collection.Span, DiagnosticCodes.IRUnsupported, "unsupported map key/value representation", Nothing)
                    elemWord = Nothing
                End If
            Else
                elemWord = CallRuntime(ctx, atFn, IRType.I64, cVal, iVal)
            End If
            BindEmitPattern(ctx, pattern, elemT, elemWord)
            bodyAction()
            If Not ctx.BlockTerminated Then
                Dim curIdx = EmitLoad(ctx, idxSlot, IRType.I64)
                Dim nextIdx = EmitBinary(ctx, IRBinaryOp.[Add], curIdx, IRConstant.Int(1, 64), IRType.I64)
                EmitStore(ctx, idxSlot, IRType.I64, nextIdx)
                EmitBr(ctx, header2.Label)
            End If
            SwitchBlock(ctx, exit2)
            ctx.PopScope()
        End Sub

        Friend Sub BindEmitPattern(ctx As FunctionContext, pattern As PatternNode, elemType As AxType, elemWord As IRValue)
            Dim vp = TryCast(pattern, VariablePatternNode)
            If vp IsNot Nothing Then
                Dim typed = If(elemType.IsUnit, CType(Nothing, IRValue), EmitFromWord(ctx, elemWord, elemType))
                If elemType.IsUnit Then Return
                Dim slot = EmitAlloca(ctx, elemType.IRType, "b")
                EmitStore(ctx, slot, elemType.IRType, typed)
                ctx.AddVariable(vp.Name, elemType, slot)
                Return
            End If
            If TypeOf pattern Is WildcardPatternNode Then Return
            Dim asPat = TryCast(pattern, AsPatternNode)
            If asPat IsNot Nothing Then
                Dim typed = EmitFromWord(ctx, elemWord, elemType)
                Dim slot = EmitAlloca(ctx, elemType.IRType, "b")
                EmitStore(ctx, slot, elemType.IRType, typed)
                ctx.AddVariable(asPat.Name, elemType, slot)
                BindEmitPattern(ctx, asPat.Pattern, elemType, elemWord)
                Return
            End If
            Dim guard = TryCast(pattern, GuardPatternNode)
            If guard IsNot Nothing Then
                BindEmitPattern(ctx, guard.Pattern, elemType, elemWord)
                Return
            End If
            Dim tup = TryCast(pattern, TuplePatternNode)
            If tup IsNot Nothing Then
                Dim ptr = EmitFromWord(ctx, elemWord, elemType)
                For i As Integer = 0 To tup.Elements.Count - 1
                    Dim fw = CallRuntime(ctx, "axm_tuple_get", IRType.I64, ptr, IRConstant.Int(i, 64))
                    BindEmitPattern(ctx, tup.Elements(i), elemType.TupleElements(i), fw)
                Next
                Return
            End If
            Fail(pattern.Span, DiagnosticCodes.IRUnsupported, "unsupported iteration pattern", Nothing)
        End Sub

        ' -----------------------------------------------------------------
        ' Indexing (at) / mutation (set!)
        ' -----------------------------------------------------------------

        Friend Function EmitAtExpression(ctx As FunctionContext, expr As AtExprNode) As IRValue
            Dim currentType = TypeOfExpr(expr.Arguments(0))
            Dim currentValue = EmitExpr(ctx, expr.Arguments(0))
            If expr.Arguments.Count = 1 Then
                If currentType.IsRef Then
                    Dim word = CallRuntime(ctx, "axm_ref_get", IRType.I64, currentValue)
                    Return EmitFromWord(ctx, word, currentType.ElementType)
                End If
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "at requires an index", Nothing)
            End If
            For k As Integer = 1 To expr.Arguments.Count - 1
                Dim stepRes = EmitIndexOnce(ctx, currentValue, currentType, expr.Arguments(k), expr.Span)
                currentValue = stepRes.Key
                currentType = stepRes.Value
            Next
            Return currentValue
        End Function

        Friend Function EmitIndexOnce(ctx As FunctionContext, currentValue As IRValue, currentType As AxType, indexExpr As ExprNode, span As SourceSpan) As KeyValuePair(Of IRValue, AxType)
            Dim idxType = TypeOfExpr(indexExpr)
            If currentType.IsVector Then
                Dim vecIr = currentType.IRType
                Dim laneType = currentType.LaneType
                Dim lit = DirectCast(indexExpr, IntegerLiteralExprNode)
                Dim v = EmitVectorLaneExtract(ctx, currentValue, vecIr, laneType.IRType, CInt(lit.Value))
                Return New KeyValuePair(Of IRValue, AxType)(v, laneType)
            End If
            Dim indexValue = EmitToIndexI64(ctx, EmitExpr(ctx, indexExpr), idxType)
            Dim nextType = StepIndexTypeKnown(currentType, indexExpr, idxType)
            Dim result As IRValue
            If currentType.IsVec Then
                Dim word = CallRuntime(ctx, "axm_vec_at", IRType.I64, currentValue, indexValue)
                result = EmitFromWord(ctx, word, nextType)
            ElseIf currentType.IsArray Then
                CallRuntimeVoid(ctx, "axm_arr_check", currentValue, indexValue, IRConstant.Int(ArrayElemSize(nextType), 64))
                Dim ptr = EmitGep(ctx, nextType.IRType, currentValue, indexValue)
                result = EmitLoad(ctx, ptr, nextType.IRType)
            ElseIf currentType.IsStr Then
                result = CallRuntime(ctx, "axm_str_at", IRType.I32, currentValue, indexValue)
            ElseIf currentType.IsMap Then
                Dim keyWord = EmitToWord(ctx, indexValue, currentType.ElementType)
                Dim word = CallRuntime(ctx, "axm_map_at", IRType.I64, currentValue, keyWord)
                result = EmitFromWord(ctx, word, nextType)
            ElseIf currentType.IsTuple Then
                Dim lit = DirectCast(indexExpr, IntegerLiteralExprNode)
                Dim word = CallRuntime(ctx, "axm_tuple_get", IRType.I64, currentValue, IRConstant.Int(CInt(lit.Value), 64))
                result = EmitFromWord(ctx, word, nextType)
            Else
                Fail(span, DiagnosticCodes.IRUnsupported, "at is not supported for " & currentType.Describe(), Nothing)
                result = Nothing
            End If
            Return New KeyValuePair(Of IRValue, AxType)(result, nextType)
        End Function

        Friend Function StepIndexTypeKnown(baseType As AxType, indexExpr As ExprNode, idxType As AxType) As AxType
            If baseType.IsVec OrElse baseType.IsArray Then Return baseType.ElementType
            If baseType.IsStr Then Return AxType.CharType
            If baseType.IsBytes Then Return AxType.IntegerType(IRType.I8)
            If baseType.IsMap Then Return baseType.ValueType
            If baseType.IsTuple Then
                Dim lit = DirectCast(indexExpr, IntegerLiteralExprNode)
                Return baseType.TupleElements(CInt(lit.Value))
            End If
            If baseType.IsVector Then Return baseType.LaneType
            Fail(indexExpr.Span, DiagnosticCodes.IRUnsupported, "indexing is not supported for " & baseType.Describe(), Nothing)
            Return AxType.BottomType
        End Function

        Friend Function EmitSetExpression(ctx As FunctionContext, expr As SetExprNode) As IRValue
            Dim place = DirectCast(expr.Target, AtPlaceNode)
            Dim firstType = TypeOfExpr(place.Arguments(0))
            Dim containerValue = EmitExpr(ctx, place.Arguments(0))
            If firstType.IsRef AndAlso place.Arguments.Count = 1 Then
                Dim v = EmitExpr(ctx, expr.Value)
                Dim w = EmitToWord(ctx, v, firstType.ElementType)
                CallRuntimeVoid(ctx, "axm_ref_set", containerValue, w)
                Return Nothing
            End If
            Dim containerType = firstType
            Dim idx = 1
            While idx < place.Arguments.Count - 1
                Dim stepRes = EmitIndexOnce(ctx, containerValue, containerType, place.Arguments(idx), expr.Span)
                containerValue = stepRes.Key
                containerType = stepRes.Value
                idx += 1
            End While
            Dim indexExpr = place.Arguments(place.Arguments.Count - 1)
            Dim indexValueRaw = EmitExpr(ctx, indexExpr)
            Dim indexValue = If(containerType.IsArray OrElse containerType.IsVec, EmitToIndexI64(ctx, indexValueRaw, TypeOfExpr(indexExpr)), indexValueRaw)
            If containerType.IsArray Then
                CallRuntimeVoid(ctx, "axm_arr_check", containerValue, indexValue, IRConstant.Int(ArrayElemSize(containerType.ElementType), 64))
                Dim ptr = EmitGep(ctx, containerType.ElementType.IRType, containerValue, indexValue)
                Dim v = EmitExpr(ctx, expr.Value)
                EmitStore(ctx, ptr, containerType.ElementType.IRType, v)
                Return Nothing
            End If
            If containerType.IsVec Then
                Dim v = EmitExpr(ctx, expr.Value)
                Dim w = EmitToWord(ctx, v, containerType.ElementType)
                CallRuntimeVoid(ctx, "axm_vec_set", containerValue, indexValue, w)
                Return Nothing
            End If
            If containerType.IsMap Then
                Dim kw = EmitToWord(ctx, indexValue, containerType.ElementType)
                Dim v = EmitExpr(ctx, expr.Value)
                Dim vw = EmitToWord(ctx, v, containerType.ValueType)
                CallRuntimeVoid(ctx, "axm_map_set", containerValue, kw, vw)
                Return Nothing
            End If
            Fail(expr.Span, DiagnosticCodes.IRUnsupported, "set! is not supported for " & containerType.Describe(), Nothing)
            Return Nothing
        End Function

        ' -----------------------------------------------------------------
        ' Match (built-in Option/Res/List/tuple/literal patterns)
        ' -----------------------------------------------------------------

        Private Function InferPattern(pattern As PatternNode, scrutType As AxType, bindScope As InferScope, outerScope As InferScope) As Boolean
            If pattern Is Nothing Then Return False
            If TypeOf pattern Is WildcardPatternNode Then Return False
            Dim vp = TryCast(pattern, VariablePatternNode)
            If vp IsNot Nothing Then
                If bindScope.Vars.ContainsKey(vp.Name) Then
                    Fail(vp.Span, DiagnosticCodes.DuplicateBinding, "duplicate pattern binder '" & vp.Name & "'", Nothing)
                Else
                    CheckLocalShadowing(vp.Name, vp.Span, outerScope, "pattern binder")
                End If
                bindScope.Vars(vp.Name) = scrutType
                Return False
            End If
            Dim asPat = TryCast(pattern, AsPatternNode)
            If asPat IsNot Nothing Then
                If bindScope.Vars.ContainsKey(asPat.Name) Then
                    Fail(asPat.Span, DiagnosticCodes.DuplicateBinding, "duplicate pattern binder '" & asPat.Name & "'", Nothing)
                Else
                    CheckLocalShadowing(asPat.Name, asPat.Span, outerScope, "pattern binder")
                End If
                bindScope.Vars(asPat.Name) = scrutType
                Return InferPattern(asPat.Pattern, scrutType, bindScope, outerScope)
            End If
            Dim guard = TryCast(pattern, GuardPatternNode)
            If guard IsNot Nothing Then
                InferPattern(guard.Pattern, scrutType, bindScope, outerScope)
                Dim gt = InferExpr(guard.Condition, bindScope)
                EnsureAssignable(AxType.BoolType, gt, guard.Condition.Span, "match guard")
                Return True
            End If
            Dim litPat = TryCast(pattern, LiteralPatternNode)
            If litPat IsNot Nothing Then
                Dim lt = InferExpr(litPat.Literal, outerScope)
                EnsureAssignable(scrutType, lt, litPat.Span, "literal pattern")
                Return True
            End If
            Dim tupPat = TryCast(pattern, TuplePatternNode)
            If tupPat IsNot Nothing Then
                If Not scrutType.IsTuple OrElse scrutType.TupleElements.Count <> tupPat.Elements.Count Then
                    Fail(tupPat.Span, DiagnosticCodes.IRTypeMismatch, "tuple pattern does not match type " & scrutType.Describe(), Nothing)
                End If
                Dim refutable = False
                For i As Integer = 0 To tupPat.Elements.Count - 1
                    If InferPattern(tupPat.Elements(i), scrutType.TupleElements(i), bindScope, outerScope) Then refutable = True
                Next
                Return refutable
            End If
            Dim ctorPat = TryCast(pattern, ConstructorPatternNode)
            If ctorPat IsNot Nothing Then
                If scrutType.IsData Then
                    Dim idc = scrutType.FindDataCtor(ctorPat.Name)
                    If idc Is Nothing Then
                        Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "data type '" & scrutType.Describe() & "' has no constructor '" & ctorPat.Name & "'", "constructors: " & String.Join(", ", scrutType.DataConstructors.Select(Function(c) c.Name)))
                    End If
                    If ctorPat.Arguments.Count <> idc.FieldTypes.Count Then
                        Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "constructor pattern '" & ctorPat.Name & "' expects " & idc.FieldTypes.Count.ToString() & " argument(s), found " & ctorPat.Arguments.Count.ToString(), Nothing)
                    End If
                    For ai As Integer = 0 To ctorPat.Arguments.Count - 1
                        InferPattern(ctorPat.Arguments(ai), idc.FieldTypes(ai), bindScope, outerScope)
                    Next
                    Return True
                End If
                If _recordDecls.ContainsKey(ctorPat.Name) Then
                    If Not scrutType.IsRecord OrElse Not String.Equals(scrutType.RecordName, ctorPat.Name, StringComparison.Ordinal) Then
                        Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "record pattern '" & ctorPat.Name & "' does not match type " & scrutType.Describe(), Nothing)
                    End If
                    If ctorPat.Arguments.Count <> scrutType.TupleElements.Count Then
                        Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch,
                             "record pattern '" & ctorPat.Name & "' expects " & scrutType.TupleElements.Count & " subpattern(s), found " & ctorPat.Arguments.Count, Nothing)
                    End If
                    Dim recRefutable = False
                    For i As Integer = 0 To ctorPat.Arguments.Count - 1
                        If InferPattern(ctorPat.Arguments(i), scrutType.TupleElements(i), bindScope, outerScope) Then recRefutable = True
                    Next
                    Return recRefutable
                End If
                Select Case ctorPat.Name
                    Case "Some"
                        If Not scrutType.IsOpt OrElse ctorPat.Arguments.Count <> 1 Then Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "Some pattern requires (Opt T) and one argument", Nothing)
                        InferPattern(ctorPat.Arguments(0), scrutType.ElementType, bindScope, outerScope)
                        Return True
                    Case "None"
                        If Not scrutType.IsOpt OrElse ctorPat.Arguments.Count <> 0 Then Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "None pattern requires (Opt T)", Nothing)
                        Return True
                    Case "Ok"
                        If Not scrutType.IsRes OrElse ctorPat.Arguments.Count <> 1 Then Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "Ok pattern requires (Res T E) and one argument", Nothing)
                        InferPattern(ctorPat.Arguments(0), scrutType.ElementType, bindScope, outerScope)
                        Return True
                    Case "Err"
                        If Not scrutType.IsRes OrElse ctorPat.Arguments.Count <> 1 Then Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "Err pattern requires (Res T E) and one argument", Nothing)
                        InferPattern(ctorPat.Arguments(0), scrutType.ValueType, bindScope, outerScope)
                        Return True
                    Case "Nil"
                        If Not scrutType.IsList OrElse ctorPat.Arguments.Count <> 0 Then Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "Nil pattern requires (List T)", Nothing)
                        Return True
                    Case "Cons"
                        If Not scrutType.IsList OrElse ctorPat.Arguments.Count <> 2 Then Fail(ctorPat.Span, DiagnosticCodes.IRTypeMismatch, "Cons pattern requires (List T) and two arguments", Nothing)
                        If InferPattern(ctorPat.Arguments(0), scrutType.ElementType, bindScope, outerScope) Then Return True
                        InferPattern(ctorPat.Arguments(1), scrutType, bindScope, outerScope)
                        Return True
                    Case Else
                        Fail(ctorPat.Span, DiagnosticCodes.IRUnsupported, "unsupported constructor pattern '" & ctorPat.Name & "'", "only built-in Some/None/Ok/Err/Nil/Cons patterns and declared record patterns are supported by the LLVM backend")
                End Select
            End If
            Fail(pattern.Span, DiagnosticCodes.IRUnsupported, "unsupported pattern kind '" & pattern.GetType().Name & "'", Nothing)
            Return True
        End Function

        Friend Function InferMatchExpr(expr As MatchExprNode, scope As InferScope) As AxType
            Dim scrutType = InferExpr(expr.Scrutinee, scope)
            Dim resultType As AxType = Nothing
            For Each clause In expr.Clauses
                Dim child As New InferScope(scope)
                InferPattern(clause.Pattern, scrutType, child, scope)
                Dim bt = InferExprList(clause.Body, child)
                If resultType Is Nothing Then
                    resultType = bt
                Else
                    resultType = JoinTypes(resultType, bt, clause.Span, "match clauses")
                End If
            Next
            Dim witness As String = Nothing
            If Not PatternMatrixCovers(scrutType, expr.Clauses, witness) Then
                Fail(expr.Span, DiagnosticCodes.NonExhaustiveMatch,
                     "match on " & scrutType.Describe() & " is not exhaustive: missing pattern " & witness,
                     "add a branch covering " & witness & " or a final wildcard branch; guarded patterns do not count toward coverage")
            End If
            If resultType Is Nothing Then Return AxType.UnitType
            Return resultType
        End Function

        Private Function PatternMatrixCovers(scrutType As AxType, clauses As List(Of MatchClauseNode), ByRef witness As String) As Boolean
            Dim rows As New List(Of List(Of PatternNode))()
            For Each clause In clauses
                If PatternHasGuard(clause.Pattern) Then Continue For
                rows.Add(New List(Of PatternNode)() From {clause.Pattern})
            Next
            Dim types As New List(Of AxType)() From {scrutType}
            Dim found As String = Nothing
            Dim uncovered = FindUncoveredRow(rows, types, found)
            If uncovered Then
                witness = If(String.IsNullOrEmpty(found), "_", found)
                Return False
            End If
            Return True
        End Function

        Private Function UnwrapAsPattern(p As PatternNode) As PatternNode
            Dim asPat = TryCast(p, AsPatternNode)
            While asPat IsNot Nothing
                p = asPat.Pattern
                asPat = TryCast(p, AsPatternNode)
            End While
            Return p
        End Function

        Private Function IsWildcardPattern(p As PatternNode) As Boolean
            Return p Is Nothing OrElse TypeOf p Is WildcardPatternNode OrElse TypeOf p Is VariablePatternNode
        End Function

        Private Function BoolLiteralPatternValue(p As PatternNode, ByRef value As Boolean) As Boolean
            Dim lit = TryCast(p, LiteralPatternNode)
            If lit Is Nothing Then Return False
            Dim bl = TryCast(lit.Literal, BoolLiteralExprNode)
            If bl Is Nothing Then Return False
            value = bl.Value
            Return True
        End Function

        Private Class CoverageConstructor
            Public Name As String
            Public ArgumentTypes As List(Of AxType)
            Public Kind As Integer ' 0 = literal bool, 1 = named constructor/record/tuple
            Public BoolValue As Boolean
        End Class

        Private Function EnumerateConstructors(t As AxType) As List(Of CoverageConstructor)
            Dim list As New List(Of CoverageConstructor)()
            If t.IsBool Then
                list.Add(New CoverageConstructor With {.Name = "true", .ArgumentTypes = New List(Of AxType)(), .Kind = 0, .BoolValue = True})
                list.Add(New CoverageConstructor With {.Name = "false", .ArgumentTypes = New List(Of AxType)(), .Kind = 0, .BoolValue = False})
                Return list
            End If
            If t.IsUnit Then
                list.Add(New CoverageConstructor With {.Name = "()", .ArgumentTypes = New List(Of AxType)(), .Kind = 1})
                Return list
            End If
            If t.IsOpt Then
                list.Add(New CoverageConstructor With {.Name = "None", .ArgumentTypes = New List(Of AxType)(), .Kind = 1})
                list.Add(New CoverageConstructor With {.Name = "Some", .ArgumentTypes = New List(Of AxType)() From {t.ElementType}, .Kind = 1})
                Return list
            End If
            If t.IsRes Then
                list.Add(New CoverageConstructor With {.Name = "Ok", .ArgumentTypes = New List(Of AxType)() From {t.ElementType}, .Kind = 1})
                list.Add(New CoverageConstructor With {.Name = "Err", .ArgumentTypes = New List(Of AxType)() From {t.ValueType}, .Kind = 1})
                Return list
            End If
            If t.IsList Then
                list.Add(New CoverageConstructor With {.Name = "Nil", .ArgumentTypes = New List(Of AxType)(), .Kind = 1})
                list.Add(New CoverageConstructor With {.Name = "Cons", .ArgumentTypes = New List(Of AxType)() From {t.ElementType, t}, .Kind = 1})
                Return list
            End If
            If t.IsTuple Then
                list.Add(New CoverageConstructor With {.Name = "tuple", .ArgumentTypes = New List(Of AxType)(t.TupleElements), .Kind = 1})
                Return list
            End If
            If t.IsRecord Then
                list.Add(New CoverageConstructor With {.Name = t.RecordName, .ArgumentTypes = New List(Of AxType)(t.TupleElements), .Kind = 1})
                Return list
            End If
            If t.IsData Then
                For Each dc In t.DataConstructors
                    list.Add(New CoverageConstructor With {.Name = dc.Name, .ArgumentTypes = New List(Of AxType)(dc.FieldTypes), .Kind = 1})
                Next
                Return list
            End If
            Return Nothing
        End Function

        Private Function PatternMatchesConstructor(p As PatternNode, ctor As CoverageConstructor) As Boolean
            p = UnwrapAsPattern(p)
            If IsWildcardPattern(p) Then Return True
            If ctor.Kind = 0 Then
                Dim bv As Boolean
                Return BoolLiteralPatternValue(p, bv) AndAlso bv = ctor.BoolValue
            End If
            Dim lit = TryCast(p, LiteralPatternNode)
            If lit IsNot Nothing Then
                If TypeOf lit.Literal Is UnitLiteralExprNode Then Return ctor.Name = "()"
                Return False
            End If
            Dim ctorPat = TryCast(p, ConstructorPatternNode)
            If ctorPat IsNot Nothing Then Return String.Equals(ctorPat.Name, ctor.Name, StringComparison.Ordinal)
            Dim tupPat = TryCast(p, TuplePatternNode)
            If tupPat IsNot Nothing Then Return ctor.Name = "tuple" OrElse ctor.Name.StartsWith("(")
            Return False
        End Function

        Private Function ConstructorSubpatterns(p As PatternNode, ctor As CoverageConstructor) As List(Of PatternNode)
            p = UnwrapAsPattern(p)
            If IsWildcardPattern(p) Then
                Dim wild As New List(Of PatternNode)()
                For i As Integer = 0 To ctor.ArgumentTypes.Count - 1
                    wild.Add(New WildcardPatternNode(Nothing))
                Next
                Return wild
            End If
            Dim ctorPat = TryCast(p, ConstructorPatternNode)
            If ctorPat IsNot Nothing Then Return ctorPat.Arguments
            Dim tupPat = TryCast(p, TuplePatternNode)
            If tupPat IsNot Nothing Then Return tupPat.Elements
            Return New List(Of PatternNode)()
        End Function

        ''' <summary>
        ''' Maranget-style usability check: returns True if some value matching the types is not
        ''' covered by any row, and writes a witness pattern description into <paramref name="witness"/>.
        ''' </summary>
        Private Function FindUncoveredRow(rows As List(Of List(Of PatternNode)), types As List(Of AxType), ByRef witness As String) As Boolean
            If types.Count = 0 Then
                If rows.Count = 0 Then
                    witness = ""
                    Return True
                End If
                Return False
            End If
            Dim headType = types(0)
            Dim restTypes As New List(Of AxType)()
            For i As Integer = 1 To types.Count - 1
                restTypes.Add(types(i))
            Next

            Dim defaultRows As New List(Of List(Of PatternNode))()
            For Each row In rows
                Dim hp = UnwrapAsPattern(row(0))
                If IsWildcardPattern(hp) Then
                    Dim rest As New List(Of PatternNode)()
                    For i As Integer = 1 To row.Count - 1
                        rest.Add(row(i))
                    Next
                    defaultRows.Add(rest)
                End If
            Next

            If defaultRows.Count = rows.Count Then
                Dim allWildWitness As String = Nothing
                If FindUncoveredRow(defaultRows, restTypes, allWildWitness) Then
                    witness = "_" & allWildWitness
                    Return True
                End If
                Return False
            End If

            Dim ctors = EnumerateConstructors(headType)
            If ctors Is Nothing Then
                ' Infinite or open type: only a wildcard row can cover every value.
                If defaultRows.Count = 0 Then
                    Dim restWitness As String = Nothing
                    Dim restRows As New List(Of List(Of PatternNode))()
                    Dim uncoveredRest = FindUncoveredRow(restRows, restTypes, restWitness)
                    witness = "_" & If(uncoveredRest, restWitness, "")
                    Return True
                End If
                Dim tailWitness As String = Nothing
                Dim uncovered = FindUncoveredRow(defaultRows, restTypes, tailWitness)
                If uncovered Then
                    witness = "_" & tailWitness
                    Return True
                End If
                Return False
            End If

            For Each ctor In ctors
                Dim specialized As New List(Of List(Of PatternNode))()
                For Each row In rows
                    Dim hp = UnwrapAsPattern(row(0))
                    If IsWildcardPattern(hp) Then
                        Dim newRow As New List(Of PatternNode)()
                        For i As Integer = 0 To ctor.ArgumentTypes.Count - 1
                            newRow.Add(New WildcardPatternNode(Nothing))
                        Next
                        For i As Integer = 1 To row.Count - 1
                            newRow.Add(row(i))
                        Next
                        specialized.Add(newRow)
                    ElseIf PatternMatchesConstructor(hp, ctor) Then
                        Dim subs = ConstructorSubpatterns(hp, ctor)
                        Dim newRow As New List(Of PatternNode)()
                        For i As Integer = 0 To ctor.ArgumentTypes.Count - 1
                            If i < subs.Count Then newRow.Add(subs(i)) Else newRow.Add(New WildcardPatternNode(Nothing))
                        Next
                        For i As Integer = 1 To row.Count - 1
                            newRow.Add(row(i))
                        Next
                        specialized.Add(newRow)
                    End If
                Next
                Dim newTypes As New List(Of AxType)()
                newTypes.AddRange(ctor.ArgumentTypes)
                newTypes.AddRange(restTypes)
                Dim subWitness As String = Nothing
                If FindUncoveredRow(specialized, newTypes, subWitness) Then
                    Dim argWitness As String = Nothing
                    If ctor.ArgumentTypes.Count > 0 Then
                        ' subWitness contains the argument witnesses followed by the tail witness; split them.
                        Dim argsWitnessText = TakeLeadingWitnesses(subWitness, ctor.ArgumentTypes)
                        argWitness = If(String.IsNullOrEmpty(argsWitnessText), " _".Trim(), " " & argsWitnessText)
                    End If
                    witness = ctor.Name & argWitness & subWitness
                    Return True
                End If
            Next
            Return False
        End Function

        Private Function TakeLeadingWitnesses(text As String, argTypes As List(Of AxType)) As String
            ' Witnesses are only used for human-readable diagnostics; keep the full text for robustness.
            Return text
        End Function

        Private Function PatternHasGuard(p As PatternNode) As Boolean
            If p Is Nothing Then Return False
            Dim g = TryCast(p, GuardPatternNode)
            If g IsNot Nothing Then Return True
            Dim a = TryCast(p, AsPatternNode)
            If a IsNot Nothing Then Return PatternHasGuard(a.Pattern)
            Dim t = TryCast(p, TuplePatternNode)
            If t IsNot Nothing Then
                For Each e In t.Elements
                    If PatternHasGuard(e) Then Return True
                Next
            End If
            Dim c = TryCast(p, ConstructorPatternNode)
            If c IsNot Nothing Then
                For Each e In c.Arguments
                    If PatternHasGuard(e) Then Return True
                Next
            End If
            Return False
        End Function

        Private Function PatternIsIrrefutable(pattern As PatternNode) As Boolean
            If pattern Is Nothing Then Return True
            If TypeOf pattern Is WildcardPatternNode OrElse TypeOf pattern Is VariablePatternNode Then Return True
            Dim asPat = TryCast(pattern, AsPatternNode)
            If asPat IsNot Nothing Then Return PatternIsIrrefutable(asPat.Pattern)
            Dim tup = TryCast(pattern, TuplePatternNode)
            If tup IsNot Nothing Then
                For Each e In tup.Elements
                    If Not PatternIsIrrefutable(e) Then Return False
                Next
                Return True
            End If
            Dim ctor = TryCast(pattern, ConstructorPatternNode)
            If ctor IsNot Nothing Then
                ' Some/Ok/Err/Cons are refutable even if their fields are irrefutable
                If ctor.Name = "Cons" OrElse ctor.Name = "Some" OrElse ctor.Name = "Ok" OrElse ctor.Name = "Err" Then Return False
                If ctor.Name = "None" OrElse ctor.Name = "Nil" Then Return False
                If _dataConstructors.ContainsKey(ctor.Name) Then Return False
                For Each e In ctor.Arguments
                    If Not PatternIsIrrefutable(e) Then Return False
                Next
                Return True
            End If
            Return False
        End Function

        Private Function PatternCondition(ctx As FunctionContext, pattern As PatternNode, value As IRValue, t As AxType) As IRValue
            If pattern Is Nothing OrElse TypeOf pattern Is WildcardPatternNode OrElse TypeOf pattern Is VariablePatternNode Then
                Return IRConstant.Bool(True)
            End If
            Dim asPat = TryCast(pattern, AsPatternNode)
            If asPat IsNot Nothing Then Return PatternCondition(ctx, asPat.Pattern, value, t)
            Dim guard = TryCast(pattern, GuardPatternNode)
            If guard IsNot Nothing Then Return PatternCondition(ctx, guard.Pattern, value, t)
            Dim litPat = TryCast(pattern, LiteralPatternNode)
            If litPat IsNot Nothing Then
                Dim litVal = EmitExpr(ctx, litPat.Literal)
                Dim lt = TypeOfExpr(litPat.Literal)
                Return EmitEqualValues(ctx, value, litVal, lt)
            End If
            If t.IsTuple Then
                Dim tupPat = DirectCast(pattern, TuplePatternNode)
                Dim ptr = value
                Dim acc As IRValue = IRConstant.Bool(True)
                For i As Integer = 0 To tupPat.Elements.Count - 1
                    Dim fw = CallRuntime(ctx, "axm_tuple_get", IRType.I64, ptr, IRConstant.Int(i, 64))
                    Dim fv = EmitFromWord(ctx, fw, t.TupleElements(i))
                    Dim c = PatternCondition(ctx, tupPat.Elements(i), fv, t.TupleElements(i))
                    acc = EmitBinary(ctx, IRBinaryOp.And, acc, c, IRType.I1)
                Next
                Return acc
            End If
            Dim ctorPat = DirectCast(pattern, ConstructorPatternNode)
            If t.IsData Then
                Dim pdc = t.FindDataCtor(ctorPat.Name)
                If pdc Is Nothing Then Return IRConstant.Bool(False)
                Dim tagW = CallRuntime(ctx, "axm_tuple_get", IRType.I64, value, IRConstant.Int(0, 64))
                Dim tagOk = EmitCompare(ctx, IRCompareOp.EQ, tagW, IRConstant.Int(pdc.Tag, 64), IRType.I64)
                Dim condSlotD = EmitAlloca(ctx, IRType.I1, "pcond")
                EmitStore(ctx, condSlotD, IRType.I1, IRConstant.Bool(False))
                Dim thenD = NewBlock(ctx, "pcond_match")
                Dim endD = NewBlock(ctx, "pcond_end")
                EmitCondBr(ctx, tagOk, thenD.Label, endD.Label)
                SwitchBlock(ctx, thenD)
                Dim accD As IRValue = IRConstant.Bool(True)
                For i As Integer = 0 To ctorPat.Arguments.Count - 1
                    Dim fwD = CallRuntime(ctx, "axm_tuple_get", IRType.I64, value, IRConstant.Int(i + 1, 64))
                    Dim fvD = EmitFromWord(ctx, fwD, pdc.FieldTypes(i))
                    Dim cD = PatternCondition(ctx, ctorPat.Arguments(i), fvD, pdc.FieldTypes(i))
                    accD = EmitBinary(ctx, IRBinaryOp.And, accD, cD, IRType.I1)
                Next
                EmitStore(ctx, condSlotD, IRType.I1, accD)
                EmitBr(ctx, endD.Label)
                SwitchBlock(ctx, endD)
                Return EmitLoad(ctx, condSlotD, IRType.I1)
            End If
            If t.IsRecord Then
                If Not String.Equals(ctorPat.Name, t.RecordName, StringComparison.Ordinal) Then
                    Return IRConstant.Bool(False)
                End If
                Dim acc As IRValue = IRConstant.Bool(True)
                For i As Integer = 0 To ctorPat.Arguments.Count - 1
                    Dim fw = CallRuntime(ctx, "axm_tuple_get", IRType.I64, value, IRConstant.Int(i, 64))
                    Dim fv = EmitFromWord(ctx, fw, t.TupleElements(i))
                    Dim c = PatternCondition(ctx, ctorPat.Arguments(i), fv, t.TupleElements(i))
                    acc = EmitBinary(ctx, IRBinaryOp.And, acc, c, IRType.I1)
                Next
                Return acc
            End If
            Select Case ctorPat.Name
                Case "Some"
                    Dim isSomeW = CallRuntime(ctx, "axm_opt_is_some", IRType.I64, value)
                    Dim isSome = EmitCompare(ctx, IRCompareOp.NE, isSomeW, IRConstant.Int(0, 64), IRType.I64)
                    If ctorPat.Arguments.Count = 1 AndAlso Not PatternIsIrrefutable(ctorPat.Arguments(0)) Then
                        Dim pw = CallRuntime(ctx, "axm_opt_get_or", IRType.I64, value, IRConstant.Int(0, 64))
                        Dim pv = EmitFromWord(ctx, pw, t.ElementType)
                        Dim inner = PatternCondition(ctx, ctorPat.Arguments(0), pv, t.ElementType)
                        Return EmitBinary(ctx, IRBinaryOp.And, isSome, inner, IRType.I1)
                    End If
                    Return isSome
                Case "None"
                    Dim isSomeW = CallRuntime(ctx, "axm_opt_is_some", IRType.I64, value)
                    Return EmitCompare(ctx, IRCompareOp.EQ, isSomeW, IRConstant.Int(0, 64), IRType.I64)
                Case "Ok", "Err"
                    Dim tag = CallRuntime(ctx, "axm_res_tag", IRType.I64, value)
                    Dim expectTag = If(ctorPat.Name = "Ok", 0, 1)
                    Dim isTag = EmitCompare(ctx, IRCompareOp.EQ, tag, IRConstant.Int(expectTag, 64), IRType.I64)
                    Dim payloadType = If(ctorPat.Name = "Ok", t.ElementType, t.ValueType)
                    If ctorPat.Arguments.Count = 1 AndAlso Not PatternIsIrrefutable(ctorPat.Arguments(0)) Then
                        Dim pw = CallRuntime(ctx, "axm_res_val_or", IRType.I64, value, IRConstant.Int(0, 64))
                        Dim pv = EmitFromWord(ctx, pw, payloadType)
                        Dim inner = PatternCondition(ctx, ctorPat.Arguments(0), pv, payloadType)
                        Return EmitBinary(ctx, IRBinaryOp.And, isTag, inner, IRType.I1)
                    End If
                    Return isTag
                Case "Nil"
                    Return EmitCompare(ctx, IRCompareOp.EQ, value, IRConstant.NullPtr(), IRType.Ptr)
                Case "Cons"
                    Dim notNil = EmitCompare(ctx, IRCompareOp.NE, value, IRConstant.NullPtr(), IRType.Ptr)
                    If PatternIsIrrefutable(ctorPat.Arguments(0)) AndAlso PatternIsIrrefutable(ctorPat.Arguments(1)) Then Return notNil
                    Dim hw = CallRuntime(ctx, "axm_list_head_or", IRType.I64, value, IRConstant.Int(0, 64))
                    Dim hv = EmitFromWord(ctx, hw, t.ElementType)
                    Dim c1 = PatternCondition(ctx, ctorPat.Arguments(0), hv, t.ElementType)
                    Dim tv = CallRuntime(ctx, "axm_list_tail_or", IRType.Ptr, value, IRConstant.NullPtr())
                    Dim c2 = PatternCondition(ctx, ctorPat.Arguments(1), tv, t)
                    Return EmitBinary(ctx, IRBinaryOp.And, notNil, EmitBinary(ctx, IRBinaryOp.And, c1, c2, IRType.I1), IRType.I1)
                Case Else
                    Fail(ctorPat.Span, DiagnosticCodes.IRUnsupported, "unsupported constructor pattern '" & ctorPat.Name & "'", Nothing)
                    Return IRConstant.Bool(False)
            End Select
        End Function

        Friend Function EmitMatchExpr(ctx As FunctionContext, expr As MatchExprNode) As IRValue
            Dim scrutType = TypeOfExpr(expr.Scrutinee)
            Dim resultType = TypeOfExpr(expr)
            Dim scrutVal = EmitExpr(ctx, expr.Scrutinee)
            Dim scrutSlot = EmitAlloca(ctx, scrutType.IRType, "scrut")
            EmitStore(ctx, scrutSlot, scrutType.IRType, scrutVal)
            Dim resultSlot As IRRegister = Nothing
            If Not resultType.IsVoid Then
                resultSlot = EmitAlloca(ctx, resultType.IRType, "match_res")
            End If
            Dim endBlock = NewBlock(ctx, "match_end")
            For Each clause In expr.Clauses
                Dim caseVal = EmitLoad(ctx, scrutSlot, scrutType.IRType)
                Dim cond = PatternCondition(ctx, clause.Pattern, caseVal, scrutType)
                Dim bodyBlock = NewBlock(ctx, "match_case")
                Dim nextBlock = NewBlock(ctx, "match_next")
                EmitCondBr(ctx, cond, bodyBlock.Label, nextBlock.Label)
                SwitchBlock(ctx, bodyBlock)
                ctx.PushScope()
                BindEmitPatternFromValue(ctx, clause.Pattern, scrutType, caseVal)
                ' evaluate guards (if any) after bindings
                If PatternHasGuard(clause.Pattern) Then
                    Dim guardOk = EmitGuardConditions(ctx, clause.Pattern)
                    Dim guardBody = NewBlock(ctx, "guard_ok")
                    EmitCondBr(ctx, guardOk, guardBody.Label, nextBlock.Label)
                    SwitchBlock(ctx, guardBody)
                End If
                Dim bodyVal = EmitExprList(ctx, clause.Body)
                If Not ctx.BlockTerminated Then
                    If Not resultType.IsVoid AndAlso bodyVal IsNot Nothing Then
                        EmitStore(ctx, resultSlot, resultType.IRType, bodyVal)
                    End If
                    EmitBr(ctx, endBlock.Label)
                End If
                ctx.PopScope()
                SwitchBlock(ctx, nextBlock)
            Next
            ' No clause matched: deterministic trap
            Dim trapStr = New IRGlobalRef(GetStringGlobal("match: no clause matched"), IRType.Ptr)
            Dim trapCode = New IRGlobalRef(GetStringGlobal("E1007"), IRType.Ptr)
            CallRuntimeVoid(ctx, "axm_trap_code", trapCode, trapStr)
            EmitRawUnreachable(ctx)
            SwitchBlock(ctx, endBlock)
            If resultType.IsVoid Then Return Nothing
            Return EmitLoad(ctx, resultSlot, resultType.IRType)
        End Function

        Private Sub BindEmitPatternFromValue(ctx As FunctionContext, pattern As PatternNode, t As AxType, value As IRValue)
            If pattern Is Nothing OrElse TypeOf pattern Is WildcardPatternNode Then Return
            Dim vp = TryCast(pattern, VariablePatternNode)
            If vp IsNot Nothing Then
                Dim slot = EmitAlloca(ctx, t.IRType, "b")
                EmitStore(ctx, slot, t.IRType, value)
                ctx.AddVariable(vp.Name, t, slot)
                Return
            End If
            Dim asPat = TryCast(pattern, AsPatternNode)
            If asPat IsNot Nothing Then
                Dim slot = EmitAlloca(ctx, t.IRType, "b")
                EmitStore(ctx, slot, t.IRType, value)
                ctx.AddVariable(asPat.Name, t, slot)
                BindEmitPatternFromValue(ctx, asPat.Pattern, t, value)
                Return
            End If
            Dim guard = TryCast(pattern, GuardPatternNode)
            If guard IsNot Nothing Then
                BindEmitPatternFromValue(ctx, guard.Pattern, t, value)
                Return
            End If
            Dim tupPat = TryCast(pattern, TuplePatternNode)
            If tupPat IsNot Nothing Then
                For i As Integer = 0 To tupPat.Elements.Count - 1
                    Dim fw = CallRuntime(ctx, "axm_tuple_get", IRType.I64, value, IRConstant.Int(i, 64))
                    Dim fv = EmitFromWord(ctx, fw, t.TupleElements(i))
                    BindEmitPatternFromValue(ctx, tupPat.Elements(i), t.TupleElements(i), fv)
                Next
                Return
            End If
            Dim ctorPat = TryCast(pattern, ConstructorPatternNode)
            If ctorPat IsNot Nothing Then
                If t.IsData Then
                    Dim bdc = t.FindDataCtor(ctorPat.Name)
                    If bdc IsNot Nothing Then
                        For i As Integer = 0 To ctorPat.Arguments.Count - 1
                            Dim fwB = CallRuntime(ctx, "axm_tuple_get", IRType.I64, value, IRConstant.Int(i + 1, 64))
                            Dim fvB = EmitFromWord(ctx, fwB, bdc.FieldTypes(i))
                            BindEmitPatternFromValue(ctx, ctorPat.Arguments(i), bdc.FieldTypes(i), fvB)
                        Next
                    End If
                    Return
                End If
                If t.IsRecord Then
                    If String.Equals(ctorPat.Name, t.RecordName, StringComparison.Ordinal) Then
                        For i As Integer = 0 To ctorPat.Arguments.Count - 1
                            Dim fw = CallRuntime(ctx, "axm_tuple_get", IRType.I64, value, IRConstant.Int(i, 64))
                            Dim fv = EmitFromWord(ctx, fw, t.TupleElements(i))
                            BindEmitPatternFromValue(ctx, ctorPat.Arguments(i), t.TupleElements(i), fv)
                        Next
                    End If
                    Return
                End If
                Select Case ctorPat.Name
                    Case "Some"
                        If ctorPat.Arguments.Count = 1 Then
                            Dim pw = CallRuntime(ctx, "axm_opt_get", IRType.I64, value)
                            BindEmitPatternFromValue(ctx, ctorPat.Arguments(0), t.ElementType, EmitFromWord(ctx, pw, t.ElementType))
                        End If
                    Case "Ok"
                        If ctorPat.Arguments.Count = 1 Then
                            Dim pw = CallRuntime(ctx, "axm_res_val", IRType.I64, value)
                            BindEmitPatternFromValue(ctx, ctorPat.Arguments(0), t.ElementType, EmitFromWord(ctx, pw, t.ElementType))
                        End If
                    Case "Err"
                        If ctorPat.Arguments.Count = 1 Then
                            Dim pw = CallRuntime(ctx, "axm_res_val", IRType.I64, value)
                            BindEmitPatternFromValue(ctx, ctorPat.Arguments(0), t.ValueType, EmitFromWord(ctx, pw, t.ValueType))
                        End If
                    Case "Cons"
                        If ctorPat.Arguments.Count = 2 Then
                            Dim hw = CallRuntime(ctx, "axm_list_head", IRType.I64, value)
                            BindEmitPatternFromValue(ctx, ctorPat.Arguments(0), t.ElementType, EmitFromWord(ctx, hw, t.ElementType))
                            Dim tv = CallRuntime(ctx, "axm_list_tail", IRType.Ptr, value)
                            BindEmitPatternFromValue(ctx, ctorPat.Arguments(1), t, tv)
                        End If
                End Select
            End If
        End Sub

        Private Function EmitGuardConditions(ctx As FunctionContext, pattern As PatternNode) As IRValue
            Dim guard = TryCast(pattern, GuardPatternNode)
            If guard IsNot Nothing Then
                Dim inner = EmitGuardConditions(ctx, guard.Pattern)
                Dim cond = EmitExpr(ctx, guard.Condition)
                Return EmitBinary(ctx, IRBinaryOp.And, inner, cond, IRType.I1)
            End If
            Dim asPat = TryCast(pattern, AsPatternNode)
            If asPat IsNot Nothing Then Return EmitGuardConditions(ctx, asPat.Pattern)
            Dim t = TryCast(pattern, TuplePatternNode)
            If t IsNot Nothing Then
                Dim acc As IRValue = IRConstant.Bool(True)
                For Each e In t.Elements
                    acc = EmitBinary(ctx, IRBinaryOp.And, acc, EmitGuardConditions(ctx, e), IRType.I1)
                Next
                Return acc
            End If
            Dim c = TryCast(pattern, ConstructorPatternNode)
            If c IsNot Nothing Then
                Dim acc As IRValue = IRConstant.Bool(True)
                For Each e In c.Arguments
                    acc = EmitBinary(ctx, IRBinaryOp.And, acc, EmitGuardConditions(ctx, e), IRType.I1)
                Next
                Return acc
            End If
            Return IRConstant.Bool(True)
        End Function

    End Class

End Namespace
