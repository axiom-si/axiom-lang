Imports System.Globalization
Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen

    ''' <summary>
    ''' Core helpers shared by the AXIOM standard-library lowering:
    ''' runtime declaration/calls, uniform 64-bit word encoding, structural
    ''' equality/ordering/formatting helpers and closure utilities.
    ''' </summary>
    Friend Partial Class LlvmIRGenerator

        Private ReadOnly _stdCmpFuncs As New Dictionary(Of String, String)(StringComparer.Ordinal)
        Private ReadOnly _stdEqFuncs As New Dictionary(Of String, String)(StringComparer.Ordinal)
        Private ReadOnly _stdFmtFuncs As New Dictionary(Of String, String)(StringComparer.Ordinal)
        Private ReadOnly _stdThunks As New Dictionary(Of String, String)(StringComparer.Ordinal)
        Private _stdHelperCounter As Integer
        Private _stdLambdaCounter As Integer
        Private ReadOnly _exprFunctionTargets As New Dictionary(Of ExprNode, String)()

        ' -----------------------------------------------------------------
        ' Runtime function declaration / call helpers
        ' -----------------------------------------------------------------

        Friend Function DeclareRuntime(name As String, returnType As IRType, ParamArray parameterTypes As IRType()) As IRGlobalRef
            If _module.GetFunction(name) Is Nothing Then
                _module.DeclareFunction(name, returnType, parameterTypes)
            End If
            Return New IRGlobalRef(name, IRType.Ptr)
        End Function

        Friend Function CallRuntime(ctx As FunctionContext, name As String, returnType As IRType, ParamArray args As IRValue()) As IRRegister
            Dim ptypes = args.Select(Function(a) a.Type).ToArray()
            Dim callee = DeclareRuntime(name, returnType, ptypes)
            Return EmitCall(ctx, returnType, callee, args)
        End Function

        Friend Sub CallRuntimeVoid(ctx As FunctionContext, name As String, ParamArray args As IRValue())
            Dim ptypes = args.Select(Function(a) a.Type).ToArray()
            Dim callee = DeclareRuntime(name, IRType.Void, ptypes)
            EmitCall(ctx, IRType.Void, callee, args)
        End Sub

        Private Function NextStdHelperName(prefix As String) As String
            _stdHelperCounter += 1
            Return prefix & _stdHelperCounter.ToString(CultureInfo.InvariantCulture)
        End Function

        ' -----------------------------------------------------------------
        ' Uniform word encoding
        ' -----------------------------------------------------------------

        Friend Function StdTypeKey(t As AxType) As String
            Return t.Kind.ToString() & ":" & t.Describe()
        End Function

        Friend Function EmitToWord(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If value Is Nothing Then
                Fail(DummySpan(), DiagnosticCodes.IRCompileFailure, "internal error: cannot encode an empty value as a word", Nothing)
            End If
            Select Case t.Kind
                Case AxKind.RatValue
                    Return value
                Case AxKind.IntValue
                    If t.IRType.BitWidth = 64 Then Return value
                    Return EmitCast(ctx, IRCastOp.SExt, value, t.IRType, IRType.I64)
                Case AxKind.Bool
                    Return EmitCast(ctx, IRCastOp.ZExt, value, IRType.I1, IRType.I64)
                Case AxKind.CharValue, AxKind.Ordering
                    Return EmitCast(ctx, IRCastOp.ZExt, value, IRType.I32, IRType.I64)
                Case AxKind.Float
                    If t.IRType.Kind = IRTypeKind.Float32 Then
                        Dim bits32 = EmitCast(ctx, IRCastOp.BitCast, value, t.IRType, IRType.I32)
                        Return EmitCast(ctx, IRCastOp.ZExt, bits32, IRType.I32, IRType.I64)
                    End If
                    Return EmitCast(ctx, IRCastOp.BitCast, value, t.IRType, IRType.I64)
                Case AxKind.Str, AxKind.ArrayValue, AxKind.VecValue, AxKind.OptValue, AxKind.ResValue,
                     AxKind.ListValue, AxKind.SetValue, AxKind.MapValue, AxKind.RefValue, AxKind.TupleValue, AxKind.RecordValue, AxKind.DataValue,
                     AxKind.FunctionValue, AxKind.HandleValue, AxKind.BytesValue
                    Return EmitCast(ctx, IRCastOp.PtrToInt, value, IRType.Ptr, IRType.I64)
                Case Else
                    Fail(DummySpan(), DiagnosticCodes.IRTypeMismatch, "type " & t.Describe() & " cannot be stored in a container or closure", Nothing)
                    Return value
            End Select
        End Function

        Friend Function EmitFromWord(ctx As FunctionContext, word As IRValue, t As AxType) As IRValue
            Select Case t.Kind
                Case AxKind.RatValue
                    Return word
                Case AxKind.IntValue
                    If t.IRType.BitWidth = 64 Then Return word
                    Return EmitCast(ctx, IRCastOp.Trunc, word, IRType.I64, t.IRType)
                Case AxKind.Bool
                    Return EmitCast(ctx, IRCastOp.Trunc, word, IRType.I64, IRType.I1)
                Case AxKind.CharValue, AxKind.Ordering
                    Return EmitCast(ctx, IRCastOp.Trunc, word, IRType.I64, IRType.I32)
                Case AxKind.Float
                    If t.IRType.Kind = IRTypeKind.Float32 Then
                        Dim bits32 = EmitCast(ctx, IRCastOp.Trunc, word, IRType.I64, IRType.I32)
                        Return EmitCast(ctx, IRCastOp.BitCast, bits32, IRType.I32, t.IRType)
                    End If
                    Return EmitCast(ctx, IRCastOp.BitCast, word, IRType.I64, t.IRType)
                Case AxKind.Str, AxKind.ArrayValue, AxKind.VecValue, AxKind.OptValue, AxKind.ResValue,
                     AxKind.ListValue, AxKind.SetValue, AxKind.MapValue, AxKind.RefValue, AxKind.TupleValue, AxKind.RecordValue, AxKind.DataValue,
                     AxKind.FunctionValue, AxKind.HandleValue, AxKind.BytesValue
                    Return EmitCast(ctx, IRCastOp.IntToPtr, word, IRType.I64, IRType.Ptr)
                Case Else
                    Fail(DummySpan(), DiagnosticCodes.IRTypeMismatch, "type " & t.Describe() & " cannot be loaded from a word slot", Nothing)
                    Return word
            End Select
        End Function

        Friend Function EmitToPtr(ctx As FunctionContext, word As IRValue) As IRValue
            Return EmitCast(ctx, IRCastOp.IntToPtr, word, IRType.I64, IRType.Ptr)
        End Function

        Friend Function EmitPtrWord(ctx As FunctionContext, ptr As IRValue) As IRValue
            Return EmitCast(ctx, IRCastOp.PtrToInt, ptr, IRType.Ptr, IRType.I64)
        End Function

        Friend Function IsBigIntType(t As AxType) As Boolean
            Return t IsNot Nothing AndAlso t.Kind = AxKind.IntValue AndAlso Not t.IsFixedWidthInteger
        End Function

        ' Convert an AXIOM integer value to a raw machine i64 (unboxing arbitrary-precision Int).
        Friend Function EmitToI64Value(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If t Is Nothing Then Return value
            If IsBigIntType(t) Then
                Return CallRuntime(ctx, "axm_int_to_i64", IRType.I64, value)
            End If
            If t.Kind = AxKind.IntValue AndAlso t.IRType.BitWidth < 64 Then
                Dim op = If(t.IsUnsignedInteger, IRCastOp.ZExt, IRCastOp.SExt)
                Return EmitCast(ctx, op, value, t.IRType, IRType.I64)
            End If
            Return value
        End Function

        ' Convert an AXIOM integer value to a machine index i64 (bounds/range trap E1005).
        Friend Function EmitToIndexI64(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If t IsNot Nothing AndAlso IsBigIntType(t) Then
                Return CallRuntime(ctx, "axm_int_to_index", IRType.I64, value)
            End If
            Return EmitToI64Value(ctx, value, t)
        End Function

        ' Coerce a numeric value (Rat, Int) to an exact rational handle.
        Friend Function EmitToRatHandle(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If t IsNot Nothing AndAlso t.IsRat Then Return value
            If IsBigIntType(t) Then Return CallRuntime(ctx, "axm_rat_from_int", IRType.I64, value)
            If t IsNot Nothing AndAlso t.IsInteger Then
                Dim h = EmitEnsureIntHandle(ctx, value, t)
                Return CallRuntime(ctx, "axm_rat_from_int", IRType.I64, h)
            End If
            Return value
        End Function

        ' Coerce any AXIOM integer value to an arbitrary-precision Int handle.
        Friend Function EmitEnsureIntHandle(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If IsBigIntType(t) Then Return value
            Return CallRuntime(ctx, "axm_int_from_i64", IRType.I64, EmitToI64Value(ctx, value, t))
        End Function

        ' Convert a raw machine i64 into an AXIOM integer value of type t.
        Friend Function EmitFromI64Value(ctx As FunctionContext, valueI64 As IRValue, t As AxType) As IRValue
            If t Is Nothing Then Return valueI64
            If IsBigIntType(t) Then
                Return CallRuntime(ctx, "axm_int_from_i64", IRType.I64, valueI64)
            End If
            If t.Kind = AxKind.IntValue AndAlso t.IRType.BitWidth < 64 Then
                Return EmitCast(ctx, IRCastOp.Trunc, valueI64, IRType.I64, t.IRType)
            End If
            Return valueI64
        End Function

        ' -----------------------------------------------------------------
        ' Comparability / printability checks
        ' -----------------------------------------------------------------

        Private Sub EmitDataEqualityFunctionBody(ctx As FunctionContext, t As AxType)
            Dim wa = New IRRegister("a", IRType.I64)
            Dim wb = New IRRegister("b", IRType.I64)
            Dim pa = EmitToPtr(ctx, wa)
            Dim pb = EmitToPtr(ctx, wb)
            Dim tagA = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pa, IRConstant.Int(0, 64))
            Dim tagB = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pb, IRConstant.Int(0, 64))
            Dim resSlot = EmitAlloca(ctx, IRType.I1, "deqres")
            EmitStore(ctx, resSlot, IRType.I1, IRConstant.Bool(False))
            Dim endBlock = NewBlock(ctx, "deq_end")
            For Each dc In t.DataConstructors
                Dim cA = EmitCompare(ctx, IRCompareOp.EQ, tagA, IRConstant.Int(dc.Tag, 64), IRType.I64)
                Dim cB = EmitCompare(ctx, IRCompareOp.EQ, tagB, IRConstant.Int(dc.Tag, 64), IRType.I64)
                Dim cond = EmitBinary(ctx, IRBinaryOp.And, cA, cB, IRType.I1)
                Dim deqCaseBlk = NewBlock(ctx, "deq_case")
                Dim deqNextBlk = NewBlock(ctx, "deq_next")
                EmitCondBr(ctx, cond, deqCaseBlk.Label, deqNextBlk.Label)
                SwitchBlock(ctx, deqCaseBlk)
                Dim eq As IRValue = IRConstant.Bool(True)
                For fi As Integer = 0 To dc.FieldTypes.Count - 1
                    Dim ft = dc.FieldTypes(fi)
                    Dim fa = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pa, IRConstant.Int(fi + 1, 64))
                    Dim fb = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pb, IRConstant.Int(fi + 1, 64))
                    Dim fe As IRValue
                    If ft.IsData Then
                        Dim nfn = GetEqualityFunction(ft)
                        Dim nw = EmitCall(ctx, IRType.I64, New IRGlobalRef(nfn, IRType.Ptr), New IRValue() {IRConstant.NullPtr(), fa, fb})
                        fe = EmitCompare(ctx, IRCompareOp.NE, nw, IRConstant.Int(0, 64), IRType.I64)
                    Else
                        fe = EmitEqWords(ctx, fa, fb, ft)
                    End If
                    eq = EmitBinary(ctx, IRBinaryOp.And, eq, fe, IRType.I1)
                Next
                EmitStore(ctx, resSlot, IRType.I1, eq)
                EmitBr(ctx, endBlock.Label)
                SwitchBlock(ctx, deqNextBlk)
            Next
            EmitBr(ctx, endBlock.Label)
            SwitchBlock(ctx, endBlock)
            Dim res = EmitLoad(ctx, resSlot, IRType.I1)
            EmitRet(ctx, EmitCast(ctx, IRCastOp.ZExt, res, IRType.I1, IRType.I64))
        End Sub

        Private Sub EmitDataCompareFunctionBody(ctx As FunctionContext, t As AxType)
            Dim wa = New IRRegister("a", IRType.I64)
            Dim wb = New IRRegister("b", IRType.I64)
            Dim pa = EmitToPtr(ctx, wa)
            Dim pb = EmitToPtr(ctx, wb)
            Dim tagA = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pa, IRConstant.Int(0, 64))
            Dim tagB = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pb, IRConstant.Int(0, 64))
            Dim resSlot = EmitAlloca(ctx, IRType.I32, "dcmpres")
            EmitStore(ctx, resSlot, IRType.I32, CallRuntime(ctx, "axm_cmp_i64", IRType.I32, tagA, tagB))
            Dim endBlock = NewBlock(ctx, "dcmp_end")
            For Each dc In t.DataConstructors
                Dim cA = EmitCompare(ctx, IRCompareOp.EQ, tagA, IRConstant.Int(dc.Tag, 64), IRType.I64)
                Dim cB = EmitCompare(ctx, IRCompareOp.EQ, tagB, IRConstant.Int(dc.Tag, 64), IRType.I64)
                Dim cond = EmitBinary(ctx, IRBinaryOp.And, cA, cB, IRType.I1)
                Dim dcmpCaseBlk = NewBlock(ctx, "dcmp_case")
                Dim dcmpNextBlk = NewBlock(ctx, "dcmp_next")
                EmitCondBr(ctx, cond, dcmpCaseBlk.Label, dcmpNextBlk.Label)
                SwitchBlock(ctx, dcmpCaseBlk)
                Dim gcmp As IRValue = IRConstant.Int(1, 32)
                For fi As Integer = dc.FieldTypes.Count - 1 To 0 Step -1
                    Dim ft = dc.FieldTypes(fi)
                    Dim fa = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pa, IRConstant.Int(fi + 1, 64))
                    Dim fb = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pb, IRConstant.Int(fi + 1, 64))
                    Dim fc As IRValue
                    If ft.IsData Then
                        Dim nfn = GetCompareFunction(ft)
                        Dim nw = EmitCall(ctx, IRType.I64, New IRGlobalRef(nfn, IRType.Ptr), New IRValue() {IRConstant.NullPtr(), fa, fb})
                        fc = EmitCast(ctx, IRCastOp.Trunc, nw, IRType.I64, IRType.I32)
                    Else
                        fc = EmitCompareWords(ctx, fa, fb, ft)
                    End If
                    Dim fIsEq = EmitCompare(ctx, IRCompareOp.EQ, fc, IRConstant.Int(1, 32), IRType.I32)
                    gcmp = EmitSelect(ctx, fIsEq, gcmp, fc, IRType.I32)
                Next
                EmitStore(ctx, resSlot, IRType.I32, gcmp)
                EmitBr(ctx, endBlock.Label)
                SwitchBlock(ctx, dcmpNextBlk)
            Next
            EmitBr(ctx, endBlock.Label)
            SwitchBlock(ctx, endBlock)
            Dim res = EmitLoad(ctx, resSlot, IRType.I32)
            EmitRet(ctx, EmitCast(ctx, IRCastOp.ZExt, res, IRType.I32, IRType.I64))
        End Sub

        Friend Sub EnsureStdComparable(t As AxType, span As SourceSpan, context As String)
            EnsureStdComparableVisited(t, span, context, New HashSet(Of AxType)())
        End Sub

        Private Sub EnsureStdComparableVisited(t As AxType, span As SourceSpan, context As String, visited As HashSet(Of AxType))
            If t Is Nothing Then Return
            If Not visited.Add(t) Then Return
            Select Case t.Kind
                Case AxKind.FunctionValue, AxKind.HandleValue
                    Fail(span, DiagnosticCodes.IRTypeMismatch, "type " & t.Describe() & " is not comparable (" & context & ")", "functions and opaque handles cannot be compared, hashed or used as Map/Set keys")
                Case AxKind.ArrayValue, AxKind.VectorValue, AxKind.BytesValue
                    Fail(span, DiagnosticCodes.IRUnsupported, "comparison of " & t.Describe() & " is not supported by the LLVM backend (" & context & ")", Nothing)
                Case AxKind.OptValue, AxKind.ListValue, AxKind.VecValue, AxKind.SetValue, AxKind.RefValue
                    EnsureStdComparableVisited(t.ElementType, span, context, visited)
                Case AxKind.ResValue, AxKind.MapValue
                    EnsureStdComparableVisited(t.ElementType, span, context, visited)
                    EnsureStdComparableVisited(t.ValueType, span, context, visited)
                Case AxKind.TupleValue, AxKind.RecordValue
                    For Each et In t.TupleElements
                        EnsureStdComparableVisited(et, span, context, visited)
                    Next
                Case AxKind.DataValue
                    For Each c In t.DataConstructors
                        For Each et In c.FieldTypes
                            EnsureStdComparableVisited(et, span, context, visited)
                        Next
                    Next
            End Select
        End Sub

        Friend Sub EnsureStdPrintable(t As AxType, span As SourceSpan, context As String)
            EnsureStdPrintableVisited(t, span, context, New HashSet(Of AxType)())
        End Sub

        Private Sub EnsureStdPrintableVisited(t As AxType, span As SourceSpan, context As String, visited As HashSet(Of AxType))
            If t Is Nothing Then Return
            If Not visited.Add(t) Then Return
            Select Case t.Kind
                Case AxKind.FunctionValue, AxKind.ArrayValue, AxKind.VectorValue, AxKind.RefValue, AxKind.BytesValue
                    Fail(span, DiagnosticCodes.IRUnsupported, "type " & t.Describe() & " is not printable (" & context & ")", Nothing)
                Case AxKind.OptValue, AxKind.ListValue, AxKind.VecValue, AxKind.SetValue
                    EnsureStdPrintableVisited(t.ElementType, span, context, visited)
                Case AxKind.ResValue, AxKind.MapValue
                    EnsureStdPrintableVisited(t.ElementType, span, context, visited)
                    EnsureStdPrintableVisited(t.ValueType, span, context, visited)
                Case AxKind.TupleValue, AxKind.RecordValue
                    For Each et In t.TupleElements
                        EnsureStdPrintableVisited(et, span, context, visited)
                    Next
                Case AxKind.DataValue
                    For Each c In t.DataConstructors
                        For Each et In c.FieldTypes
                            EnsureStdPrintableVisited(et, span, context, visited)
                        Next
                    Next
            End Select
        End Sub

        ' -----------------------------------------------------------------
        ' Comparator closure (Ordering tag 0/1/2)
        ' -----------------------------------------------------------------

        Friend Function EmitComparatorClosure(ctx As FunctionContext, t As AxType) As IRValue
            Dim fnName = GetCompareFunction(t)
            Dim codeRef = New IRGlobalRef(fnName, IRType.Ptr)
            Return CallRuntime(ctx, "axm_closure_new", IRType.Ptr, IRConstant.Int(0, 64), codeRef)
        End Function

        Friend Function EmitEqualityClosure(ctx As FunctionContext, t As AxType) As IRValue
            Dim fnName = GetEqualityFunction(t)
            Dim codeRef = New IRGlobalRef(fnName, IRType.Ptr)
            Return CallRuntime(ctx, "axm_closure_new", IRType.Ptr, IRConstant.Int(0, 64), codeRef)
        End Function

        Friend Function GetCompareFunction(t As AxType) As String
            EnsureStdComparable(t, DummySpan(), "cmp")
            Dim key = StdTypeKey(t)
            Dim existing As String = Nothing
            If _stdCmpFuncs.TryGetValue(key, existing) Then Return existing
            Dim name = NextStdHelperName("axm_tc_")
            _stdCmpFuncs(key) = name
            Dim ctx = NewHelperFunction(name, IRType.I64,
                                        New IRParameter("clos", IRType.Ptr),
                                        New IRParameter("a", IRType.I64),
                                        New IRParameter("b", IRType.I64))
            If t.IsData Then
                EmitDataCompareFunctionBody(ctx, t)
                Return name
            End If
            Dim ord = EmitCompareWords(ctx, New IRRegister("a", IRType.I64), New IRRegister("b", IRType.I64), t)
            Dim widened = EmitCast(ctx, IRCastOp.ZExt, ord, IRType.I32, IRType.I64)
            EmitRet(ctx, widened)
            Return name
        End Function

        Friend Function GetEqualityFunction(t As AxType) As String
            EnsureStdComparable(t, DummySpan(), "=")
            Dim key = StdTypeKey(t)
            Dim existing As String = Nothing
            If _stdEqFuncs.TryGetValue(key, existing) Then Return existing
            Dim name = NextStdHelperName("axm_te_")
            _stdEqFuncs(key) = name
            Dim ctx = NewHelperFunction(name, IRType.I64,
                                        New IRParameter("clos", IRType.Ptr),
                                        New IRParameter("a", IRType.I64),
                                        New IRParameter("b", IRType.I64))
            If t.IsData Then
                EmitDataEqualityFunctionBody(ctx, t)
                Return name
            End If
            Dim eq = EmitEqWords(ctx, New IRRegister("a", IRType.I64), New IRRegister("b", IRType.I64), t)
            Dim widened = EmitCast(ctx, IRCastOp.ZExt, eq, IRType.I1, IRType.I64)
            EmitRet(ctx, widened)
            Return name
        End Function

        Friend Function EmitCompareValues(ctx As FunctionContext, a As IRValue, b As IRValue, t As AxType) As IRValue
            EnsureStdComparable(t, DummySpan(), "cmp")
            Dim wa = EmitToWord(ctx, a, t)
            Dim wb = EmitToWord(ctx, b, t)
            Return EmitCompareWords(ctx, wa, wb, t)
        End Function

        Private Function EmitCompareWords(ctx As FunctionContext, wa As IRValue, wb As IRValue, t As AxType) As IRValue
            Select Case t.Kind
                Case AxKind.RatValue
                    Return CallRuntime(ctx, "axm_rat_cmp", IRType.I32, wa, wb)
                Case AxKind.IntValue
                    If Not t.IsFixedWidthInteger Then
                        Return CallRuntime(ctx, "axm_int_cmp", IRType.I32, wa, wb)
                    End If
                    Return CallRuntime(ctx, "axm_cmp_i64", IRType.I32, wa, wb)
                Case AxKind.Ordering
                    Return CallRuntime(ctx, "axm_cmp_i64", IRType.I32, wa, wb)
                Case AxKind.Bool
                    Return CallRuntime(ctx, "axm_cmp_bool", IRType.I32, wa, wb)
                Case AxKind.CharValue
                    Dim ca = EmitCast(ctx, IRCastOp.Trunc, wa, IRType.I64, IRType.I32)
                    Dim cb = EmitCast(ctx, IRCastOp.Trunc, wb, IRType.I64, IRType.I32)
                    Return CallRuntime(ctx, "axm_cmp_char", IRType.I32, ca, cb)
                Case AxKind.Float
                    If t.IRType.Kind = IRTypeKind.Float32 Then
                        Return CallRuntime(ctx, "axm_cmp_f32_bits", IRType.I32, wa, wb)
                    End If
                    Return CallRuntime(ctx, "axm_cmp_f64_bits", IRType.I32, wa, wb)
                Case AxKind.Str
                    Dim pa = EmitToPtr(ctx, wa)
                    Dim pb = EmitToPtr(ctx, wb)
                    Return CallRuntime(ctx, "axm_cmp_str", IRType.I32, pa, pb)
                Case AxKind.Unit
                    Return IRConstant.Int(1, 32)
                Case AxKind.OptValue
                    Dim cmp = EmitComparatorClosure(ctx, t.ElementType)
                    Return CallRuntime(ctx, "axm_cmp_opt", IRType.I32, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), cmp)
                Case AxKind.ResValue
                    Dim okCmp = EmitComparatorClosure(ctx, t.ElementType)
                    Dim errCmp = EmitComparatorClosure(ctx, t.ValueType)
                    Return CallRuntime(ctx, "axm_cmp_res", IRType.I32, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), okCmp, errCmp)
                Case AxKind.VecValue
                    Dim cmp = EmitComparatorClosure(ctx, t.ElementType)
                    Return CallRuntime(ctx, "axm_cmp_vec", IRType.I32, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), cmp)
                Case AxKind.ListValue
                    Dim cmp = EmitComparatorClosure(ctx, t.ElementType)
                    Return CallRuntime(ctx, "axm_cmp_list", IRType.I32, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), cmp)
                Case AxKind.SetValue
                    Dim cmp = EmitComparatorClosure(ctx, t.ElementType)
                    Return CallRuntime(ctx, "axm_cmp_set", IRType.I32, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), cmp)
                Case AxKind.MapValue
                    Dim kcmp = EmitComparatorClosure(ctx, t.ElementType)
                    Dim vcmp = EmitComparatorClosure(ctx, t.ValueType)
                    Return CallRuntime(ctx, "axm_cmp_map", IRType.I32, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), kcmp, vcmp)
                Case AxKind.TupleValue, AxKind.RecordValue
                    Dim pa = EmitToPtr(ctx, wa)
                    Dim pb = EmitToPtr(ctx, wb)
                    Dim acc As IRValue = IRConstant.Int(1, 32)
                    For i As Integer = t.TupleElements.Count - 1 To 0 Step -1
                        Dim ai = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pa, IRConstant.Int(i, 64))
                        Dim bi = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pb, IRConstant.Int(i, 64))
                        Dim ci = EmitCompareWords(ctx, ai, bi, t.TupleElements(i))
                        Dim differs = EmitCompare(ctx, IRCompareOp.NE, ci, IRConstant.Int(1, 32), IRType.I32)
                        acc = EmitSelect(ctx, differs, ci, acc, IRType.I32)
                    Next
                    Return acc
                Case AxKind.DataValue
                    Dim cfn = GetCompareFunction(t)
                    Dim cw = EmitCall(ctx, IRType.I64, New IRGlobalRef(cfn, IRType.Ptr),
                                      New IRValue() {IRConstant.NullPtr(), wa, wb})
                    Return EmitCast(ctx, IRCastOp.Trunc, cw, IRType.I64, IRType.I32)
                Case Else
                    Fail(DummySpan(), DiagnosticCodes.IRUnsupported, "cmp for type " & t.Describe() & " is not supported by the LLVM backend", Nothing)
                    Return IRConstant.Int(1, 32)
            End Select
        End Function

        Friend Function EmitEqualValues(ctx As FunctionContext, a As IRValue, b As IRValue, t As AxType) As IRValue
            EnsureStdComparable(t, DummySpan(), "=")
            Dim wa = EmitToWord(ctx, a, t)
            Dim wb = EmitToWord(ctx, b, t)
            Return EmitEqWords(ctx, wa, wb, t)
        End Function

        Private Function EmitEqWords(ctx As FunctionContext, wa As IRValue, wb As IRValue, t As AxType) As IRValue
            Select Case t.Kind
                Case AxKind.RatValue
                    Dim rr = CallRuntime(ctx, "axm_rat_eq", IRType.I64, wa, wb)
                    Return EmitCompare(ctx, IRCompareOp.NE, rr, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.IntValue
                    If Not t.IsFixedWidthInteger Then
                        Dim r = CallRuntime(ctx, "axm_int_eq", IRType.I64, wa, wb)
                        Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                    End If
                    Return EmitCompare(ctx, IRCompareOp.EQ, wa, wb, IRType.I64)
                Case AxKind.Bool, AxKind.CharValue, AxKind.Ordering
                    Return EmitCompare(ctx, IRCompareOp.EQ, wa, wb, IRType.I64)
                Case AxKind.Float
                    Dim fa = EmitFromWord(ctx, wa, t)
                    Dim fb = EmitFromWord(ctx, wb, t)
                    Return EmitCompare(ctx, IRCompareOp.OEQ, fa, fb, t.IRType)
                Case AxKind.Str
                    Dim pa = EmitToPtr(ctx, wa)
                    Dim pb = EmitToPtr(ctx, wb)
                    Dim r = CallRuntime(ctx, "axm_str_eq", IRType.I64, pa, pb)
                    Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.Unit
                    Return IRConstant.Bool(True)
                Case AxKind.OptValue
                    Dim eq = EmitEqualityClosure(ctx, t.ElementType)
                    Dim r = CallRuntime(ctx, "axm_eq_opt", IRType.I64, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), eq)
                    Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.ResValue
                    Dim okEq = EmitEqualityClosure(ctx, t.ElementType)
                    Dim errEq = EmitEqualityClosure(ctx, t.ValueType)
                    Dim r = CallRuntime(ctx, "axm_eq_res", IRType.I64, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), okEq, errEq)
                    Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.VecValue
                    Dim eq = EmitEqualityClosure(ctx, t.ElementType)
                    Dim r = CallRuntime(ctx, "axm_vec_eq", IRType.I64, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), eq)
                    Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.ListValue
                    Dim eq = EmitEqualityClosure(ctx, t.ElementType)
                    Dim r = CallRuntime(ctx, "axm_list_eq", IRType.I64, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), eq)
                    Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.SetValue
                    Dim eq = EmitEqualityClosure(ctx, t.ElementType)
                    Dim r = CallRuntime(ctx, "axm_set_eq", IRType.I64, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), eq)
                    Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.MapValue
                    Dim keyEq = EmitEqualityClosure(ctx, t.ElementType)
                    Dim valEq = EmitEqualityClosure(ctx, t.ValueType)
                    Dim r = CallRuntime(ctx, "axm_map_eq", IRType.I64, EmitToPtr(ctx, wa), EmitToPtr(ctx, wb), keyEq, valEq)
                    Return EmitCompare(ctx, IRCompareOp.NE, r, IRConstant.Int(0, 64), IRType.I64)
                Case AxKind.TupleValue, AxKind.RecordValue
                    Dim pa = EmitToPtr(ctx, wa)
                    Dim pb = EmitToPtr(ctx, wb)
                    Dim acc As IRValue = IRConstant.Bool(True)
                    For i As Integer = 0 To t.TupleElements.Count - 1
                        Dim ai = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pa, IRConstant.Int(i, 64))
                        Dim bi = CallRuntime(ctx, "axm_tuple_get", IRType.I64, pb, IRConstant.Int(i, 64))
                        Dim ei = EmitEqWords(ctx, ai, bi, t.TupleElements(i))
                        acc = EmitBinary(ctx, IRBinaryOp.And, acc, ei, IRType.I1)
                    Next
                    Return acc
                Case AxKind.DataValue
                    Dim efn = GetEqualityFunction(t)
                    Dim ew = EmitCall(ctx, IRType.I64, New IRGlobalRef(efn, IRType.Ptr),
                                      New IRValue() {IRConstant.NullPtr(), wa, wb})
                    Return EmitCompare(ctx, IRCompareOp.NE, ew, IRConstant.Int(0, 64), IRType.I64)
                Case Else
                    Fail(DummySpan(), DiagnosticCodes.IRUnsupported, "equality for type " & t.Describe() & " is not supported by the LLVM backend", Nothing)
                    Return IRConstant.Bool(False)
            End Select
        End Function

        ' -----------------------------------------------------------------
        ' Canonical formatting (str / print / fmt)
        ' -----------------------------------------------------------------

        Friend Function GetFormatterFunction(t As AxType) As String
            EnsureStdPrintable(t, DummySpan(), "print/str")
            Dim key = StdTypeKey(t)
            Dim existing As String = Nothing
            If _stdFmtFuncs.TryGetValue(key, existing) Then Return existing
            Dim name = NextStdHelperName("axm_tf_")
            _stdFmtFuncs(key) = name
            Dim ctx = NewHelperFunction(name, IRType.Void,
                                        New IRParameter("sb", IRType.Ptr),
                                        New IRParameter("w", IRType.I64))
            EmitAppendFormattedWord(ctx, New IRRegister("sb", IRType.Ptr), New IRRegister("w", IRType.I64), t)
            EmitRetVoid(ctx)
            Return name
        End Function

        Private Sub EmitAppendFormattedWord(ctx As FunctionContext, sb As IRValue, word As IRValue, t As AxType)
            Select Case t.Kind
                Case AxKind.IntValue
                    If t.IsFixedWidthInteger Then
                        CallRuntimeVoid(ctx, "axm_sb_add_i64", sb, word)
                    Else
                        CallRuntimeVoid(ctx, "axm_sb_add_int", sb, word)
                    End If
                Case AxKind.RatValue
                    CallRuntimeVoid(ctx, "axm_sb_add_rat", sb, word)
                Case AxKind.Bool
                    Dim cond = EmitCompare(ctx, IRCompareOp.NE, word, IRConstant.Int(0, 64), IRType.I64)
                    Dim trueStr = New IRGlobalRef(GetStringGlobal("true"), IRType.Ptr)
                    Dim falseStr = New IRGlobalRef(GetStringGlobal("false"), IRType.Ptr)
                    Dim chosen = EmitSelect(ctx, cond, trueStr, falseStr, IRType.Ptr)
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, chosen)
                Case AxKind.CharValue
                    Dim cp = EmitCast(ctx, IRCastOp.Trunc, word, IRType.I64, IRType.I32)
                    CallRuntimeVoid(ctx, "axm_sb_add_char", sb, cp)
                Case AxKind.Ordering
                    Dim tag = EmitCast(ctx, IRCastOp.Trunc, word, IRType.I64, IRType.I32)
                    Dim s = CallRuntime(ctx, "axm_str_ordering", IRType.Ptr, tag)
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, s)
                Case AxKind.Float
                    If t.IRType.Kind = IRTypeKind.Float32 Then
                        Dim f32 = EmitFromWord(ctx, word, t)
                        Dim s32 = CallRuntime(ctx, "axm_str_f32", IRType.Ptr, f32)
                        CallRuntimeVoid(ctx, "axm_sb_add_str", sb, s32)
                    Else
                        Dim d = EmitFromWord(ctx, word, t)
                        Dim s64 = CallRuntime(ctx, "axm_str_f64", IRType.Ptr, d)
                        CallRuntimeVoid(ctx, "axm_sb_add_str", sb, s64)
                    End If
                Case AxKind.Str
                    Dim p = EmitToPtr(ctx, word)
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, p)
                Case AxKind.Unit
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal("()"), IRType.Ptr))
                Case AxKind.OptValue
                    Dim fnName = GetFormatterFunction(t.ElementType)
                    CallRuntimeVoid(ctx, "axm_fmt_opt", sb, EmitToPtr(ctx, word), New IRGlobalRef(fnName, IRType.Ptr))
                Case AxKind.ResValue
                    Dim okFn = GetFormatterFunction(t.ElementType)
                    Dim errFn = GetFormatterFunction(t.ValueType)
                    CallRuntimeVoid(ctx, "axm_fmt_res", sb, EmitToPtr(ctx, word), New IRGlobalRef(okFn, IRType.Ptr), New IRGlobalRef(errFn, IRType.Ptr))
                Case AxKind.VecValue
                    Dim fnName = GetFormatterFunction(t.ElementType)
                    CallRuntimeVoid(ctx, "axm_fmt_vec", sb, EmitToPtr(ctx, word), New IRGlobalRef(fnName, IRType.Ptr))
                Case AxKind.ListValue
                    Dim fnName = GetFormatterFunction(t.ElementType)
                    CallRuntimeVoid(ctx, "axm_fmt_list", sb, EmitToPtr(ctx, word), New IRGlobalRef(fnName, IRType.Ptr))
                Case AxKind.SetValue
                    Dim fnName = GetFormatterFunction(t.ElementType)
                    CallRuntimeVoid(ctx, "axm_fmt_set", sb, EmitToPtr(ctx, word), New IRGlobalRef(fnName, IRType.Ptr))
                Case AxKind.MapValue
                    Dim kFn = GetFormatterFunction(t.ElementType)
                    Dim vFn = GetFormatterFunction(t.ValueType)
                    CallRuntimeVoid(ctx, "axm_fmt_map", sb, EmitToPtr(ctx, word), New IRGlobalRef(kFn, IRType.Ptr), New IRGlobalRef(vFn, IRType.Ptr))
                Case AxKind.TupleValue
                    Dim tup = EmitToPtr(ctx, word)
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal("("), IRType.Ptr))
                    For i As Integer = 0 To t.TupleElements.Count - 1
                        If i > 0 Then CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal(" "), IRType.Ptr))
                        Dim elemWord = CallRuntime(ctx, "axm_tuple_get", IRType.I64, tup, IRConstant.Int(i, 64))
                        EmitAppendFormattedWord(ctx, sb, elemWord, t.TupleElements(i))
                    Next
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal(")"), IRType.Ptr))
                Case AxKind.RecordValue
                    Dim tup = EmitToPtr(ctx, word)
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal("(" & t.RecordName), IRType.Ptr))
                    For i As Integer = 0 To t.TupleElements.Count - 1
                        CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal(" "), IRType.Ptr))
                        Dim elemWord = CallRuntime(ctx, "axm_tuple_get", IRType.I64, tup, IRConstant.Int(i, 64))
                        EmitAppendFormattedWord(ctx, sb, elemWord, t.TupleElements(i))
                    Next
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal(")"), IRType.Ptr))
                Case AxKind.DataValue
                    Dim dptr = EmitToPtr(ctx, word)
                    Dim dtag = CallRuntime(ctx, "axm_tuple_get", IRType.I64, dptr, IRConstant.Int(0, 64))
                    Dim dend = NewBlock(ctx, "datafmt_end")
                    For ci As Integer = 0 To t.DataConstructors.Count - 1
                        Dim dc = t.DataConstructors(ci)
                        Dim emitBody As Action = Sub()
                                                   CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal("(" & dc.Name), IRType.Ptr))
                                                   For fi As Integer = 0 To dc.FieldTypes.Count - 1
                                                       CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal(" "), IRType.Ptr))
                                                       Dim fw = CallRuntime(ctx, "axm_tuple_get", IRType.I64, dptr, IRConstant.Int(fi + 1, 64))
                                                       If dc.FieldTypes(fi).IsData Then
                                                           Dim ffn = GetFormatterFunction(dc.FieldTypes(fi))
                                                           EmitCall(ctx, IRType.Void, New IRGlobalRef(ffn, IRType.Ptr), New IRValue() {sb, fw})
                                                       Else
                                                           EmitAppendFormattedWord(ctx, sb, fw, dc.FieldTypes(fi))
                                                       End If
                                                   Next
                                                   CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal(")"), IRType.Ptr))
                                               End Sub
                        If ci < t.DataConstructors.Count - 1 Then
                            Dim cond = EmitCompare(ctx, IRCompareOp.EQ, dtag, IRConstant.Int(dc.Tag, 64), IRType.I64)
                            Dim cb = NewBlock(ctx, "datafmt_ctor")
                            Dim nb = NewBlock(ctx, "datafmt_next")
                            EmitCondBr(ctx, cond, cb.Label, nb.Label)
                            SwitchBlock(ctx, cb)
                            emitBody()
                            EmitBr(ctx, dend.Label)
                            SwitchBlock(ctx, nb)
                        Else
                            emitBody()
                            EmitBr(ctx, dend.Label)
                        End If
                    Next
                    SwitchBlock(ctx, dend)
                Case AxKind.HandleValue
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal("#<" & t.HandleName & ">"), IRType.Ptr))
                Case Else
                    Fail(DummySpan(), DiagnosticCodes.IRUnsupported, "printing type " & t.Describe() & " is not supported by the LLVM backend", Nothing)
            End Select
        End Sub

        ''' <summary>Append canonical text of a typed value to a string builder.</summary>
        Friend Sub EmitAppendFormattedValue(ctx As FunctionContext, sb As IRValue, value As IRValue, t As AxType)
            If t.IsUnit Then
                CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal("()"), IRType.Ptr))
                Return
            End If
            Dim word = EmitToWord(ctx, value, t)
            If t.IsStr Then
                CallRuntimeVoid(ctx, "axm_sb_add_str", sb, value)
                Return
            End If
            Dim fnName = GetFormatterFunction(t)
            Dim callee = New IRGlobalRef(fnName, IRType.Ptr)
            EmitCall(ctx, IRType.Void, callee, New List(Of IRValue) From {sb, word})
        End Sub

        Friend Function EmitValueToStr(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If t.IsStr Then Return value
            EnsureStdPrintable(t, DummySpan(), "str")
            Dim sb = CallRuntime(ctx, "axm_sb_new", IRType.Ptr)
            EmitAppendFormattedValue(ctx, sb, value, t)
            Return CallRuntime(ctx, "axm_sb_finish", IRType.Ptr, sb)
        End Function

        ' -----------------------------------------------------------------
        ' Closure creation / indirect call utilities
        ' -----------------------------------------------------------------

        Friend Function EmitCreateClosure(ctx As FunctionContext, codeName As String, captured As IEnumerable(Of KeyValuePair(Of IRValue, AxType))) As IRValue
            Dim list = New List(Of KeyValuePair(Of IRValue, AxType))(captured).ToList()
            Dim codeRef = New IRGlobalRef(codeName, IRType.Ptr)
            Dim clos = CallRuntime(ctx, "axm_closure_new", IRType.Ptr, IRConstant.Int(list.Count, 64), codeRef)
            For i As Integer = 0 To list.Count - 1
                Dim w = EmitToWord(ctx, list(i).Key, list(i).Value)
                CallRuntimeVoid(ctx, "axm_closure_set", clos, IRConstant.Int(i, 64), w)
            Next
            Return clos
        End Function

        Friend Function EmitClosureCall(ctx As FunctionContext, closure As IRValue, fnType As AxType, args As IList(Of IRValue)) As IRValue
            Dim code = CallRuntime(ctx, "axm_closure_code", IRType.Ptr, closure)
            Dim callArgs As New List(Of IRValue) From {closure}
            For i As Integer = 0 To args.Count - 1
                callArgs.Add(EmitToWord(ctx, args(i), fnType.FunctionParameters(i)))
            Next
            Dim retWord = EmitCall(ctx, IRType.I64, code, callArgs)
            If fnType.FunctionReturn Is Nothing OrElse fnType.FunctionReturn.IsVoid Then Return Nothing
            Return EmitFromWord(ctx, retWord, fnType.FunctionReturn)
        End Function

        ''' <summary>Create/return a closure value for a top-level function or symbolic builtin operator.</summary>
        Friend Function GetValueClosure(ctx As FunctionContext, target As String) As IRValue
            Dim codeName As String = Nothing
            If Not _stdThunks.TryGetValue(target, codeName) Then
                If target.StartsWith("op:", StringComparison.Ordinal) Then
                    codeName = EmitOperatorThunk(target)
                ElseIf target.StartsWith("top:", StringComparison.Ordinal) Then
                    codeName = EmitTopLevelThunk(target.Substring(4))
                Else
                    Fail(DummySpan(), DiagnosticCodes.IRCompileFailure, "internal error: unknown function value target '" & target & "'", Nothing)
                End If
                _stdThunks(target) = codeName
            End If
            Return CallRuntime(ctx, "axm_closure_new", IRType.Ptr, IRConstant.Int(0, 64), New IRGlobalRef(codeName, IRType.Ptr))
        End Function

    End Class

End Namespace
