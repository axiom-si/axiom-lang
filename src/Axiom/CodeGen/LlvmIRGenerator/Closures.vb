Imports System.Globalization
Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen

    Friend NotInheritable Class StdOperatorSpec
        Public Property OpName As String
        Public Property FnType As AxType
    End Class

    ''' <summary>First-class function values, lambda lifting and closure conversion.</summary>
    Friend Partial Class LlvmIRGenerator

        Private ReadOnly _opValueSpecs As New Dictionary(Of String, StdOperatorSpec)(StringComparer.Ordinal)

        ' -----------------------------------------------------------------
        ' Type inference
        ' -----------------------------------------------------------------

        ''' <summary>Infer an expression with an optional expected (bidirectional) type.</summary>
        Friend Function InferExprExpected(expr As ExprNode, expected As AxType, scope As InferScope, context As String) As AxType
            If expected Is Nothing Then Return InferExpr(expr, scope)
            If expected.IsFunction Then
                Dim fn = TryCast(expr, FnExprNode)
                If fn IsNot Nothing Then
                    Dim t = InferFnExpr(fn, scope, expected)
                    Return t
                End If
                Dim nm = TryCast(expr, NameExprNode)
                If nm IsNot Nothing Then
                    Dim ft = InferNameAsFunctionValue(nm, expected, scope, context)
                    If ft IsNot Nothing Then Return ft
                End If
            End If
            If expected.IsRat AndAlso (TypeOf expr Is DecimalLiteralExprNode OrElse TypeOf expr Is IntegerLiteralExprNode) Then
                _exprTypes(expr) = AxType.RatType
                Return AxType.RatType
            End If
            If expected.IsFunction Then
                Dim polyValNm = TryCast(expr, NameExprNode)
                If polyValNm IsNot Nothing Then
                    Dim pfnVal = FindPolyIdentity(polyValNm.Text, scope)
                    If pfnVal IsNot Nothing Then
                        If pfnVal.Parameters.Count <> expected.FunctionParameters.Count Then
                            Fail(polyValNm.Span, DiagnosticCodes.IRTypeMismatch, "polymorphic function '" & polyValNm.Text & "' expects " & pfnVal.Parameters.Count.ToString() & " parameter(s), but a function with " & expected.FunctionParameters.Count.ToString() & " is required", Nothing)
                        End If
                        Dim cloneVal = DirectCast(AstCloner.CloneExpr(pfnVal), FnExprNode)
                        Dim fnValT = InferFnArgWithParams(cloneVal, expected.FunctionParameters, scope, context)
                        EnsureAssignable(expected.FunctionReturn, fnValT.FunctionReturn, polyValNm.Span, context)
                        _polyValueClones(polyValNm) = cloneVal
                        _exprTypes(expr) = fnValT
                        Return fnValT
                    End If
                End If
            End If
            If expected.IsData Then
                Dim ctorValName = TryCast(expr, NameExprNode)
                If ctorValName IsNot Nothing AndAlso ctorValName.Kind = IdentifierKind.TypeOrConstructor Then
                    Dim dcv = expected.FindDataCtor(ctorValName.Text)
                    If dcv IsNot Nothing AndAlso dcv.FieldTypes.Count = 0 Then
                        _exprTypes(expr) = expected
                        Return expected
                    End If
                End If
            End If
            Dim nameNode = TryCast(expr, NameExprNode)
            If nameNode IsNot Nothing AndAlso nameNode.Kind = IdentifierKind.TypeOrConstructor Then
                If nameNode.Text = "None" AndAlso expected.IsOpt Then
                    _exprTypes(expr) = expected
                    Return expected
                End If
                If nameNode.Text = "Nil" AndAlso expected.IsList Then
                    _exprTypes(expr) = expected
                    Return expected
                End If
            End If
            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr IsNot Nothing Then
                Dim pname = DirectCastName(callExpr.Callee)
                If pname IsNot Nothing AndAlso FindPolyIdentity(pname, scope) IsNot Nothing Then
                    Dim polyFn2 = FindPolyIdentity(pname, scope)
                    If callExpr.Arguments.Count <> polyFn2.Parameters.Count Then
                        Fail(callExpr.Span, DiagnosticCodes.IRTypeMismatch, "polymorphic function '" & pname & "' expects " & polyFn2.Parameters.Count.ToString() & " argument(s), found " & callExpr.Arguments.Count.ToString(), Nothing)
                    End If
                    Dim argTs2 As New List(Of AxType)()
                    For Each ae In callExpr.Arguments
                        argTs2.Add(InferExpr(ae, scope))
                    Next
                    Dim clone2 = DirectCast(AstCloner.CloneExpr(polyFn2), FnExprNode)
                    Dim fnT2 = InferFnArgWithParams(clone2, argTs2, scope, "call to polymorphic function '" & pname & "'")
                    EnsureAssignable(expected, fnT2.FunctionReturn, callExpr.Span, context)
                    _polyCallClones(callExpr) = clone2
                    _exprTypes(expr) = fnT2.FunctionReturn
                    Return fnT2.FunctionReturn
                End If
                Dim ctorName = ConstructorCallName(callExpr.Callee)
                If ctorName IsNot Nothing Then
                    Return InferBuiltinConstructorCallExpected(ctorName, callExpr, expected, scope)
                End If
                Dim name = DirectCastName(callExpr.Callee)
                If name IsNot Nothing Then
                    Dim expectedResult = TryInferStdCallWithExpected(name, callExpr, expected, scope)
                    If expectedResult IsNot Nothing Then
                        _exprTypes(expr) = expectedResult
                        Return expectedResult
                    End If
                End If
            End If
            Dim vecLit = TryCast(expr, VecLiteralExprNode)
            If vecLit IsNot Nothing Then
                Dim r = InferVecLiteral(vecLit, expected, scope)
                _exprTypes(expr) = r
                Return r
            End If
            Dim mapLit = TryCast(expr, MapLiteralExprNode)
            If mapLit IsNot Nothing Then
                Dim r = InferMapLiteral(mapLit, expected, scope)
                _exprTypes(expr) = r
                Return r
            End If
            Dim setLit = TryCast(expr, SetLiteralExprNode)
            If setLit IsNot Nothing Then
                Dim r = InferSetLiteral(setLit, expected, scope)
                _exprTypes(expr) = r
                Return r
            End If
            Dim at = InferExpr(expr, scope)
            EnsureAssignable(expected, at, expr.Span, context)
            Return at
        End Function

        Private Function InferNameAsFunctionValue(nm As NameExprNode, expected As AxType, scope As InferScope, context As String) As AxType
            Dim localType As AxType = Nothing
            If scope.TryLookup(nm.Text, localType) Then
                EnsureAssignable(expected, localType, nm.Span, context)
                Return localType
            End If
            Dim g As GlobalBinding = Nothing
            If _globals.TryGetValue(nm.Text, g) Then
                EnsureAssignable(expected, g.ValueType, nm.Span, context)
                Return g.ValueType
            End If
            Dim sig As FunctionSignature = Nothing
            If _functions.TryGetValue(nm.Text, sig) Then
                Dim ft = AxType.FunctionOf(sig.ParameterTypes, sig.ReturnType)
                EnsureAssignable(expected, ft, nm.Span, context)
                _exprTypes(nm) = ft
                _exprFunctionTargets(nm) = "top:" & sig.Name
                Return ft
            End If
            If IsBuiltinOperatorName(nm.Text) Then
                Dim key = "op:" & nm.Text & "|" & StdTypeKey(expected)
                If Not _opValueSpecs.ContainsKey(key) Then
                    _opValueSpecs(key) = New StdOperatorSpec With {.OpName = nm.Text, .FnType = expected}
                End If
                _exprTypes(nm) = expected
                _exprFunctionTargets(nm) = key
                Return expected
            End If
            Return Nothing
        End Function

        Friend Shared Function IsBuiltinOperatorName(name As String) As Boolean
            Select Case name
                Case "+", "-", "*", "/", "div", "mod", "min", "max", "abs", "neg",
                     "=", "!=", "<", "<=", ">", ">=", "not", "xor", "and", "or", "cmp"
                    Return True
            End Select
            Return False
        End Function

        Private Function InferOperatorValueReturnType(opName As String, paramTypes As IReadOnlyList(Of AxType), expr As ExprNode) As AxType
            Select Case opName
                Case "+", "-", "*", "/", "div", "mod", "min", "max"
                    If paramTypes.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "operator '" & opName & "' as a function value expects 2 parameters", Nothing)
                    Return paramTypes(0)
                Case "abs", "neg"
                    If paramTypes.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "operator '" & opName & "' as a function value expects 1 parameter", Nothing)
                    Return paramTypes(0)
                Case "=", "!=", "<", "<=", ">", ">="
                    If paramTypes.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "operator '" & opName & "' as a function value expects 2 parameters", Nothing)
                    Return AxType.BoolType
                Case "not"
                    If paramTypes.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "operator 'not' expects 1 parameter", Nothing)
                    Return AxType.BoolType
                Case "xor", "and", "or"
                    If paramTypes.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "operator '" & opName & "' expects 2 parameters", Nothing)
                    Return AxType.BoolType
                Case "cmp"
                    If paramTypes.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cmp expects 2 parameters", Nothing)
                    Return AxType.OrderingType
            End Select
            Return Nothing
        End Function

        Private Function TryInferFnParamType(fnExpr As FnExprNode, paramName As String, scope As InferScope) As AxType
            ' Return type annotation can determine the parameter when the body returns it directly.
            If fnExpr.ReturnType IsNot Nothing AndAlso fnExpr.Body.Count > 0 Then
                Dim lastBody = fnExpr.Body(fnExpr.Body.Count - 1)
                Dim lastNm = TryCast(lastBody, NameExprNode)
                If lastNm IsNot Nothing AndAlso lastNm.Text = paramName Then
                    Return ResolveType(fnExpr.ReturnType, fnExpr.ReturnType.Span, "return type of fn")
                End If
            End If
            For Each bodyExpr In fnExpr.Body
                Dim found = ScanParamConstraint(bodyExpr, paramName, scope)
                If found IsNot Nothing Then Return found
            Next
            Return Nothing
        End Function

        Private Function ExprStaticHint(expr As ExprNode, scope As InferScope) As AxType
            If expr Is Nothing Then Return Nothing
            If TypeOf expr Is IntegerLiteralExprNode Then Return AxType.IntegerType(IRType.I64, "Int")
            If TypeOf expr Is DecimalLiteralExprNode Then Return AxType.FloatType(IRType.Double)
            If TypeOf expr Is StringLiteralExprNode Then Return AxType.StrType
            If TypeOf expr Is CharLiteralExprNode Then Return AxType.CharType
            If TypeOf expr Is BoolLiteralExprNode Then Return AxType.BoolType
            Dim nm = TryCast(expr, NameExprNode)
            If nm IsNot Nothing Then
                Dim vt As AxType = Nothing
                If scope.TryLookup(nm.Text, vt) Then Return vt
                Dim g As GlobalBinding = Nothing
                If _globals.TryGetValue(nm.Text, g) Then Return g.ValueType
            End If
            Return Nothing
        End Function

        Private Function ScanParamConstraint(expr As ExprNode, paramName As String, scope As InferScope) As AxType
            If expr Is Nothing Then Return Nothing
            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr IsNot Nothing Then
                Dim fname = DirectCastName(callExpr.Callee)
                For ai As Integer = 0 To callExpr.Arguments.Count - 1
                    Dim arg = callExpr.Arguments(ai)
                    Dim anm = TryCast(arg, NameExprNode)
                    If anm IsNot Nothing AndAlso anm.Text = paramName AndAlso fname IsNot Nothing Then
                        Select Case fname
                            Case "+", "-", "*", "min", "max", "=", "!=", "<", "<=", ">", ">="
                                For oi As Integer = 0 To callExpr.Arguments.Count - 1
                                    If oi <> ai Then
                                        Dim hint = ExprStaticHint(callExpr.Arguments(oi), scope)
                                        If hint IsNot Nothing Then Return hint
                                    End If
                                Next
                                If fname = "min" OrElse fname = "max" Then Return Nothing
                            Case "div", "mod", "even?", "odd?", "chr"
                                Return AxType.IntegerType(IRType.I64, "Int")
                            Case "vec"
                                If ai = 0 Then Return AxType.IntegerType(IRType.I64, "Int")
                            Case "insert!"
                                If ai = 1 Then Return AxType.IntegerType(IRType.I64, "Int")
                            Case "slice", "get"
                                If ai >= 1 Then Return AxType.IntegerType(IRType.I64, "Int")
                            Case "char_at", "bytes_slice_str", "bytes_get_u8", "bytes_get_i8", "bytes_get_u16", "bytes_get_i16", "bytes_get_u32", "bytes_get_i32", "bytes_get_i64", "bytes_get_f32", "bytes_get_f64"
                                If ai >= 1 Then Return AxType.IntegerType(IRType.I64, "Int")
                            Case "rng", "fenwick", "graph", "dsu", "segtree"
                                If ai = 0 Then Return AxType.IntegerType(IRType.I64, "Int")
                            Case "starts_with?", "ends_with?", "str", "chars", "split", "join", "trim", "parse_int", "parse_f64", "parse_rat", "norm"
                                Return AxType.StrType
                            Case "println", "print", "eprint", "eprintln"
                                ' println accepts any printable value; no constraint
                            Case Else
                                Dim sig As FunctionSignature = Nothing
                                If _functions.TryGetValue(fname, sig) AndAlso ai < sig.ParameterTypes.Count Then
                                    Dim pt = sig.ParameterTypes(ai)
                                    If Not pt.IsFunction AndAlso Not pt.IsData Then Return pt
                                End If
                        End Select
                    Else
                        Dim argSub = ScanParamConstraint(arg, paramName, scope)
                        If argSub IsNot Nothing Then Return argSub
                    End If
                Next
                If callExpr.Callee IsNot Nothing Then
                    ' If the callee itself is the parameter, it is called as a function value.
                    Dim calleeNm = TryCast(callExpr.Callee, NameExprNode)
                    If calleeNm IsNot Nothing AndAlso calleeNm.Text = paramName Then Return Nothing
                    Dim subCallee = ScanParamConstraint(callExpr.Callee, paramName, scope)
                    If subCallee IsNot Nothing Then Return subCallee
                End If
                Return Nothing
            End If
            Dim atExpr = TryCast(expr, AtExprNode)
            If atExpr IsNot Nothing Then
                For ai As Integer = 1 To atExpr.Arguments.Count - 1
                    Dim inm = TryCast(atExpr.Arguments(ai), NameExprNode)
                    If inm IsNot Nothing AndAlso inm.Text = paramName Then Return AxType.IntegerType(IRType.I64, "Int")
                Next
                For Each a In atExpr.Arguments
                    Dim subA = ScanParamConstraint(a, paramName, scope)
                    If subA IsNot Nothing Then Return subA
                Next
                Return Nothing
            End If
            Dim setExpr = TryCast(expr, SetExprNode)
            If setExpr IsNot Nothing Then
                Dim place = TryCast(setExpr.Target, AtPlaceNode)
                If place IsNot Nothing Then
                    For ai As Integer = 1 To place.Arguments.Count - 1
                        Dim inm2 = TryCast(place.Arguments(ai), NameExprNode)
                        If inm2 IsNot Nothing AndAlso inm2.Text = paramName Then Return AxType.IntegerType(IRType.I64, "Int")
                    Next
                    For Each pa In place.Arguments
                        Dim subP = ScanParamConstraint(pa, paramName, scope)
                        If subP IsNot Nothing Then Return subP
                    Next
                End If
                Return ScanParamConstraint(setExpr.Value, paramName, scope)
            End If
            Dim children As New List(Of ExprNode)()
            Dim ifN = TryCast(expr, IfExprNode)
            If ifN IsNot Nothing Then children.AddRange({ifN.Condition, ifN.ThenBranch, ifN.ElseBranch})
            Dim whenN = TryCast(expr, WhenExprNode)
            If whenN IsNot Nothing Then children.AddRange(whenN.Body) : children.Add(whenN.Condition)
            Dim doN = TryCast(expr, DoExprNode)
            If doN IsNot Nothing Then children.AddRange(doN.Body)
            Dim blockN = TryCast(expr, BlockExprNode)
            If blockN IsNot Nothing Then children.AddRange(blockN.Body)
            Dim rfN = TryCast(expr, ReturnFromExprNode)
            If rfN IsNot Nothing Then children.Add(rfN.Value)
            Dim trapN = TryCast(expr, TrapExprNode)
            If trapN IsNot Nothing Then children.AddRange(trapN.MessageArgs)
            Dim letN = TryCast(expr, LetExprNode)
            If letN IsNot Nothing Then
                For Each b In letN.Bindings
                    children.Add(b.Value)
                Next
                children.AddRange(letN.Body)
            End If
            Dim loopN = TryCast(expr, LoopExprNode)
            If loopN IsNot Nothing Then
                For Each b In loopN.Bindings
                    children.Add(b.Value)
                Next
                children.AddRange(loopN.Body)
            End If
            Dim recurN = TryCast(expr, RecurExprNode)
            If recurN IsNot Nothing Then children.AddRange(recurN.Arguments)
            Dim forN = TryCast(expr, ForExprNode)
            If forN IsNot Nothing Then children.Add(forN.Collection) : children.AddRange(forN.Body)
            Dim forCN = TryCast(expr, ForCollectExprNode)
            If forCN IsNot Nothing Then children.Add(forCN.Collection) : children.Add(forCN.Body)
            Dim whileN = TryCast(expr, WhileExprNode)
            If whileN IsNot Nothing Then children.Add(whileN.Condition) : children.AddRange(whileN.Body)
            Dim matchN = TryCast(expr, MatchExprNode)
            If matchN IsNot Nothing Then
                children.Add(matchN.Scrutinee)
                For Each cl In matchN.Clauses
                    children.AddRange(cl.Body)
                Next
            End If
            Dim condN = TryCast(expr, CondExprNode)
            If condN IsNot Nothing Then
                For Each cl In condN.Clauses
                    children.Add(cl.Condition) : children.Add(cl.Result)
                Next
                children.Add(condN.ElseBody)
            End If
            Dim logN = TryCast(expr, LogicalExprNode)
            If logN IsNot Nothing Then children.AddRange(logN.Operands)
            Dim vecN = TryCast(expr, VecLiteralExprNode)
            If vecN IsNot Nothing Then children.AddRange(vecN.Items)
            Dim setLitN = TryCast(expr, SetLiteralExprNode)
            If setLitN IsNot Nothing Then children.AddRange(setLitN.Items)
            Dim mapN = TryCast(expr, MapLiteralExprNode)
            If mapN IsNot Nothing Then
                For Each en In mapN.Entries
                    children.Add(en.Key) : children.Add(en.Value)
                Next
            End If
            Dim fnN = TryCast(expr, FnExprNode)
            If fnN IsNot Nothing Then children.AddRange(fnN.Body)
            For Each child In children
                Dim r = ScanParamConstraint(child, paramName, scope)
                If r IsNot Nothing Then Return r
            Next
            Return Nothing
        End Function

        Friend Function InferFnExpr(expr As FnExprNode, scope As InferScope, Optional expected As AxType = Nothing) As AxType
            Dim expectedParams As IReadOnlyList(Of AxType) = If(expected IsNot Nothing AndAlso expected.IsFunction, expected.FunctionParameters, Nothing)
            Dim paramTypes As New List(Of AxType)()
            For i As Integer = 0 To expr.Parameters.Count - 1
                Dim p = expr.Parameters(i)
                Dim pt As AxType
                If p.TypeAnnotation IsNot Nothing Then
                    pt = ResolveType(p.TypeAnnotation, p.Span, "parameter '" & p.Name & "' of fn")
                ElseIf expectedParams IsNot Nothing AndAlso i < expectedParams.Count Then
                    pt = expectedParams(i)
                Else
                    Dim inferredParam = TryInferFnParamType(expr, p.Name, scope)
                    If inferredParam Is Nothing AndAlso _fnParamHintStack.Count > 0 Then
                        Dim hdict = _fnParamHintStack.Peek()
                        If hdict.TryGetValue(p.Name, inferredParam) Then
                            ' keep the inferred hint type
                        End If
                    End If
                    If inferredParam IsNot Nothing Then
                        pt = inferredParam
                    Else
                        Fail(p.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the type of fn parameter '" & p.Name & "'",
                             "annotate it as (" & p.Name & " Type) or pass the fn to a function with a known function type")
                        pt = AxType.BottomType
                    End If
                End If
                If pt.IsVoid Then Fail(p.Span, DiagnosticCodes.IRTypeMismatch, "fn parameter '" & p.Name & "' cannot have type Unit", Nothing)
                paramTypes.Add(pt)
            Next
            If expectedParams IsNot Nothing AndAlso expectedParams.Count <> paramTypes.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                     "fn expects " & expectedParams.Count.ToString() & " parameter(s) here, found " & paramTypes.Count.ToString(), Nothing)
            End If

            Dim child As New InferScope(scope)
            Dim seen As New HashSet(Of String)(StringComparer.Ordinal)
            For i As Integer = 0 To expr.Parameters.Count - 1
                Dim pname = expr.Parameters(i).Name
                If Not seen.Add(pname) Then
                    Fail(expr.Parameters(i).Span, DiagnosticCodes.DuplicateBinding, "duplicate parameter name '" & pname & "'", Nothing)
                Else
                    CheckLocalShadowing(pname, expr.Parameters(i).Span, scope, "fn parameter")
                End If
                child.Vars(pname) = paramTypes(i)
            Next

            Dim bodyType As AxType
            _inferFnDepth += 1
            Try
                bodyType = InferExprList(expr.Body, child)
            Finally
                _inferFnDepth -= 1
            End Try
            Dim retType As AxType
            If expr.ReturnType IsNot Nothing Then
                retType = ResolveType(expr.ReturnType, expr.ReturnType.Span, "return type of fn")
                EnsureAssignable(retType, bodyType, expr.Span, "fn body")
            Else
                retType = bodyType
            End If
            If expected IsNot Nothing AndAlso expected.IsFunction Then
                EnsureAssignable(expected.FunctionReturn, retType, expr.Span, "fn return type")
            End If
            Dim fnType = AxType.FunctionOf(paramTypes, retType)
            _exprTypes(expr) = fnType
            Return fnType
        End Function

        ''' <summary>Infer a lambda argument whose parameter types are determined by the calling standard-library function.</summary>
        Friend Function InferFnArgWithParams(expr As ExprNode, paramTypes As IReadOnlyList(Of AxType), scope As InferScope, context As String) As AxType
            Dim polyValExpr = TryCast(expr, NameExprNode)
            If polyValExpr IsNot Nothing Then
                Dim polyValFn = FindPolyIdentity(polyValExpr.Text, scope)
                If polyValFn IsNot Nothing Then
                    If polyValFn.Parameters.Count <> paramTypes.Count Then
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "polymorphic function '" & polyValExpr.Text & "' has " & polyValFn.Parameters.Count.ToString() & " parameter(s), but " & paramTypes.Count.ToString() & " are expected", Nothing)
                    End If
                    Dim pvClone = DirectCast(AstCloner.CloneExpr(polyValFn), FnExprNode)
                    Dim pvType = InferFnArgWithParams(pvClone, paramTypes, scope, context)
                    _polyValueClones(polyValExpr) = pvClone
                    _exprTypes(expr) = pvType
                    Return pvType
                End If
            End If
            Dim fn = TryCast(expr, FnExprNode)
            Dim fnType As AxType
            If fn IsNot Nothing Then
                If fn.Parameters.Count <> paramTypes.Count Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, context & " expects a function with " & paramTypes.Count.ToString() & " parameter(s)", Nothing)
                End If
                Dim child As New InferScope(scope)
                Dim seen As New HashSet(Of String)(StringComparer.Ordinal)
                For i As Integer = 0 To fn.Parameters.Count - 1
                    Dim p = fn.Parameters(i)
                    Dim pt = paramTypes(i)
                    If p.TypeAnnotation IsNot Nothing Then
                        Dim annotated = ResolveType(p.TypeAnnotation, p.Span, "parameter '" & p.Name & "' of fn")
                        EnsureAssignable(pt, annotated, p.Span, context)
                    End If
                    If Not seen.Add(p.Name) Then Fail(p.Span, DiagnosticCodes.IRUnsupported, "duplicate parameter name '" & p.Name & "'", Nothing)
                    child.Vars(p.Name) = pt
                Next
                Dim bodyType = InferExprList(fn.Body, child)
                Dim retType As AxType
                If fn.ReturnType IsNot Nothing Then
                    retType = ResolveType(fn.ReturnType, fn.ReturnType.Span, "return type of fn")
                    EnsureAssignable(retType, bodyType, fn.Span, "fn body")
                Else
                    retType = bodyType
                End If
                fnType = AxType.FunctionOf(paramTypes, retType)
                _exprTypes(fn) = fnType
                Return fnType
            End If
            Dim opNameNode = TryCast(expr, NameExprNode)
            If opNameNode IsNot Nothing AndAlso IsBuiltinOperatorName(opNameNode.Text) Then
                Dim opRet = InferOperatorValueReturnType(opNameNode.Text, paramTypes, expr)
                Dim expectedOpType = AxType.FunctionOf(paramTypes, opRet)
                Dim resolved = InferNameAsFunctionValue(opNameNode, expectedOpType, scope, context)
                If resolved IsNot Nothing Then Return resolved
            End If
            fnType = InferExpr(expr, scope)
            If Not fnType.IsFunction Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, context & " requires a function argument, found " & fnType.Describe(), Nothing)
            End If
            If fnType.FunctionParameters.Count <> paramTypes.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, context & " requires a function with " & paramTypes.Count.ToString() & " parameter(s)", Nothing)
            End If
            For i As Integer = 0 To paramTypes.Count - 1
                EnsureAssignable(paramTypes(i), fnType.FunctionParameters(i), expr.Span, context & " parameter " & (i + 1).ToString())
            Next
            Return fnType
        End Function

        Friend Function EmitOperatorClosure(ctx As FunctionContext, opName As String, fnType As AxType) As IRValue
            Dim key = "op:" & opName & "|" & StdTypeKey(fnType)
            If Not _opValueSpecs.ContainsKey(key) Then
                _opValueSpecs(key) = New StdOperatorSpec With {.OpName = opName, .FnType = fnType}
            End If
            Return GetValueClosure(ctx, key)
        End Function

        ' -----------------------------------------------------------------
        ' Free variable analysis
        ' -----------------------------------------------------------------

        Private Shared Sub CollectPatternNames(pattern As PatternNode, names As HashSet(Of String))
            If pattern Is Nothing Then Return
            Dim v = TryCast(pattern, VariablePatternNode)
            If v IsNot Nothing Then names.Add(v.Name) : Return
            Dim a = TryCast(pattern, AsPatternNode)
            If a IsNot Nothing Then
                names.Add(a.Name)
                CollectPatternNames(a.Pattern, names)
                Return
            End If
            Dim tup = TryCast(pattern, TuplePatternNode)
            If tup IsNot Nothing Then
                For Each e In tup.Elements
                    CollectPatternNames(e, names)
                Next
                Return
            End If
            Dim ctor = TryCast(pattern, ConstructorPatternNode)
            If ctor IsNot Nothing Then
                For Each e In ctor.Arguments
                    CollectPatternNames(e, names)
                Next
                Return
            End If
            Dim guard = TryCast(pattern, GuardPatternNode)
            If guard IsNot Nothing Then
                CollectPatternNames(guard.Pattern, names)
            End If
        End Sub

        Private Shared Sub CollectFreeVars(node As AstNode, bound As HashSet(Of String), free As List(Of String), seen As HashSet(Of String))
            If node Is Nothing Then Return
            Dim nm = TryCast(node, NameExprNode)
            If nm IsNot Nothing Then
                If nm.Kind = IdentifierKind.ValueIdentifier AndAlso Not bound.Contains(nm.Text) AndAlso seen.Add(nm.Text) Then
                    free.Add(nm.Text)
                End If
                Return
            End If
            Dim callNode = TryCast(node, CallExprNode)
            If callNode IsNot Nothing Then
                CollectFreeVars(callNode.Callee, bound, free, seen)
                For Each a In callNode.Arguments
                    CollectFreeVars(a, bound, free, seen)
                Next
                Return
            End If
            Dim atNode = TryCast(node, AtExprNode)
            If atNode IsNot Nothing Then
                For Each a In atNode.Arguments
                    CollectFreeVars(a, bound, free, seen)
                Next
                Return
            End If
            Dim setNode = TryCast(node, SetExprNode)
            If setNode IsNot Nothing Then
                Dim atPlace = TryCast(setNode.Target, AtPlaceNode)
                If atPlace IsNot Nothing Then
                    For Each a In atPlace.Arguments
                        CollectFreeVars(a, bound, free, seen)
                    Next
                End If
                CollectFreeVars(setNode.Value, bound, free, seen)
                Return
            End If
            Dim ifNode = TryCast(node, IfExprNode)
            If ifNode IsNot Nothing Then
                CollectFreeVars(ifNode.Condition, bound, free, seen)
                CollectFreeVars(ifNode.ThenBranch, bound, free, seen)
                CollectFreeVars(ifNode.ElseBranch, bound, free, seen)
                Return
            End If
            Dim whenNode = TryCast(node, WhenExprNode)
            If whenNode IsNot Nothing Then
                CollectFreeVars(whenNode.Condition, bound, free, seen)
                For Each b In whenNode.Body
                    CollectFreeVars(b, bound, free, seen)
                Next
                Return
            End If
            Dim doNode = TryCast(node, DoExprNode)
            If doNode IsNot Nothing Then
                For Each b In doNode.Body
                    CollectFreeVars(b, bound, free, seen)
                Next
                Return
            End If
            Dim blockNode = TryCast(node, BlockExprNode)
            If blockNode IsNot Nothing Then
                For Each b In blockNode.Body
                    CollectFreeVars(b, bound, free, seen)
                Next
                Return
            End If
            Dim returnFromNode = TryCast(node, ReturnFromExprNode)
            If returnFromNode IsNot Nothing Then
                CollectFreeVars(returnFromNode.Value, bound, free, seen)
                Return
            End If
            Dim trapNode = TryCast(node, TrapExprNode)
            If trapNode IsNot Nothing Then
                For Each a In trapNode.MessageArgs
                    CollectFreeVars(a, bound, free, seen)
                Next
                Return
            End If
            Dim letNode = TryCast(node, LetExprNode)
            If letNode IsNot Nothing Then
                Dim inner = New HashSet(Of String)(bound, StringComparer.Ordinal)
                For Each bnd In letNode.Bindings
                    CollectFreeVars(bnd.Value, inner, free, seen)
                    inner.Add(bnd.Name)
                Next
                For Each b In letNode.Body
                    CollectFreeVars(b, inner, free, seen)
                Next
                Return
            End If
            Dim loopNode = TryCast(node, LoopExprNode)
            If loopNode IsNot Nothing Then
                Dim inner = New HashSet(Of String)(bound, StringComparer.Ordinal)
                For Each bnd In loopNode.Bindings
                    CollectFreeVars(bnd.Value, inner, free, seen)
                Next
                For Each bnd In loopNode.Bindings
                    inner.Add(bnd.Name)
                Next
                For Each b In loopNode.Body
                    CollectFreeVars(b, inner, free, seen)
                Next
                Return
            End If
            Dim recurNode = TryCast(node, RecurExprNode)
            If recurNode IsNot Nothing Then
                For Each a In recurNode.Arguments
                    CollectFreeVars(a, bound, free, seen)
                Next
                Return
            End If
            Dim forNode = TryCast(node, ForExprNode)
            If forNode IsNot Nothing Then
                CollectFreeVars(forNode.Collection, bound, free, seen)
                Dim inner = New HashSet(Of String)(bound, StringComparer.Ordinal)
                CollectPatternNames(forNode.Pattern, inner)
                For Each b In forNode.Body
                    CollectFreeVars(b, inner, free, seen)
                Next
                Return
            End If
            Dim forCollect = TryCast(node, ForCollectExprNode)
            If forCollect IsNot Nothing Then
                CollectFreeVars(forCollect.Collection, bound, free, seen)
                Dim inner = New HashSet(Of String)(bound, StringComparer.Ordinal)
                CollectPatternNames(forCollect.Pattern, inner)
                CollectFreeVars(forCollect.Body, inner, free, seen)
                Return
            End If
            Dim whileNode = TryCast(node, WhileExprNode)
            If whileNode IsNot Nothing Then
                CollectFreeVars(whileNode.Condition, bound, free, seen)
                For Each b In whileNode.Body
                    CollectFreeVars(b, bound, free, seen)
                Next
                Return
            End If
            Dim condNode = TryCast(node, CondExprNode)
            If condNode IsNot Nothing Then
                For Each c In condNode.Clauses
                    CollectFreeVars(c.Condition, bound, free, seen)
                    CollectFreeVars(c.Result, bound, free, seen)
                Next
                CollectFreeVars(condNode.ElseBody, bound, free, seen)
                Return
            End If
            Dim logicalNode = TryCast(node, LogicalExprNode)
            If logicalNode IsNot Nothing Then
                For Each o In logicalNode.Operands
                    CollectFreeVars(o, bound, free, seen)
                Next
                Return
            End If
            Dim fnNode = TryCast(node, FnExprNode)
            If fnNode IsNot Nothing Then
                Dim inner = New HashSet(Of String)(bound, StringComparer.Ordinal)
                For Each p In fnNode.Parameters
                    inner.Add(p.Name)
                Next
                For Each b In fnNode.Body
                    CollectFreeVars(b, inner, free, seen)
                Next
                Return
            End If
            Dim matchNode = TryCast(node, MatchExprNode)
            If matchNode IsNot Nothing Then
                CollectFreeVars(matchNode.Scrutinee, bound, free, seen)
                For Each clause In matchNode.Clauses
                    Dim inner = New HashSet(Of String)(bound, StringComparer.Ordinal)
                    CollectPatternNames(clause.Pattern, inner)
                    For Each b In clause.Body
                        CollectFreeVars(b, inner, free, seen)
                    Next
                Next
                Dim guardCheck = matchNode
                Return
            End If
            Dim vecLit = TryCast(node, VecLiteralExprNode)
            If vecLit IsNot Nothing Then
                For Each item In vecLit.Items
                    CollectFreeVars(item, bound, free, seen)
                Next
                Return
            End If
            Dim setLit = TryCast(node, SetLiteralExprNode)
            If setLit IsNot Nothing Then
                For Each item In setLit.Items
                    CollectFreeVars(item, bound, free, seen)
                Next
                Return
            End If
            Dim mapLit = TryCast(node, MapLiteralExprNode)
            If mapLit IsNot Nothing Then
                For Each entry In mapLit.Entries
                    CollectFreeVars(entry.Key, bound, free, seen)
                    CollectFreeVars(entry.Value, bound, free, seen)
                Next
                Return
            End If
        End Sub

        Private Function CollectLambdaFreeVars(expr As FnExprNode) As List(Of String)
            Dim bound As New HashSet(Of String)(StringComparer.Ordinal)
            For Each p In expr.Parameters
                bound.Add(p.Name)
            Next
            Dim free As New List(Of String)()
            Dim seen As New HashSet(Of String)(StringComparer.Ordinal)
            For Each bodyExpr In expr.Body
                CollectFreeVars(bodyExpr, bound, free, seen)
            Next
            Return free
        End Function

        ' -----------------------------------------------------------------
        ' Emission
        ' -----------------------------------------------------------------

        Friend Function EmitFnExpr(ctx As FunctionContext, expr As FnExprNode) As IRValue
            Dim fnType = TypeOfExpr(expr)
            Dim paramTypes = fnType.FunctionParameters
            Dim freeNames = CollectLambdaFreeVars(expr)
            Dim capturedTypes As New List(Of AxType)()
            Dim capturedValues As New List(Of KeyValuePair(Of IRValue, AxType))()
            Dim capturedNames As New List(Of String)()
            For Each name In freeNames
                Dim slot = ctx.LookupVariable(name)
                If slot Is Nothing Then Continue For ' global / top-level function: resolved inside lifted function
                capturedNames.Add(name)
                capturedTypes.Add(slot.ValueType)
                Dim value = EmitLoad(ctx, slot.Slot, slot.ValueType.IRType)
                capturedValues.Add(New KeyValuePair(Of IRValue, AxType)(value, slot.ValueType))
            Next
            Dim liftedName = EmitLiftedLambda(expr, fnType, capturedNames, capturedTypes)
            Return EmitCreateClosure(ctx, liftedName, capturedValues)
        End Function

        Private Function EmitLiftedLambda(expr As FnExprNode, fnType As AxType, captureNames As List(Of String), captureTypes As List(Of AxType)) As String
            _stdLambdaCounter += 1
            Dim name = "axm_fn_lambda_" & _stdLambdaCounter.ToString(CultureInfo.InvariantCulture)
            Dim parameters As New List(Of IRParameter) From {New IRParameter("env", IRType.Ptr)}
            For i As Integer = 0 To expr.Parameters.Count - 1
                parameters.Add(New IRParameter("w" & i.ToString(CultureInfo.InvariantCulture), IRType.I64))
            Next
            Dim ctx = NewHelperFunction(name, IRType.I64, parameters.ToArray())
            ctx.PushScope()
            Dim envReg As New IRRegister("env", IRType.Ptr)
            For i As Integer = 0 To expr.Parameters.Count - 1
                Dim pt = fnType.FunctionParameters(i)
                Dim w = New IRRegister("w" & i.ToString(CultureInfo.InvariantCulture), IRType.I64)
                Dim value = EmitFromWord(ctx, w, pt)
                Dim slot = EmitAlloca(ctx, pt.IRType, "p")
                EmitStore(ctx, slot, pt.IRType, value)
                ctx.AddVariable(expr.Parameters(i).Name, pt, slot)
            Next
            For i As Integer = 0 To captureNames.Count - 1
                Dim ct = captureTypes(i)
                Dim w = CallRuntime(ctx, "axm_closure_get", IRType.I64, envReg, IRConstant.Int(i, 64))
                Dim value = EmitFromWord(ctx, w, ct)
                Dim slot = EmitAlloca(ctx, ct.IRType, "cap")
                EmitStore(ctx, slot, ct.IRType, value)
                ctx.AddVariable(captureNames(i), ct, slot)
            Next
            Dim bodyValue = EmitExprList(ctx, expr.Body)
            If Not ctx.BlockTerminated Then
                If fnType.FunctionReturn Is Nothing OrElse fnType.FunctionReturn.IsUnit Then
                    EmitRet(ctx, IRConstant.Int(0, 64))
                Else
                    Dim word = EmitToWord(ctx, bodyValue, fnType.FunctionReturn)
                    EmitRet(ctx, word)
                End If
            End If
            ctx.PopScope()
            Return name
        End Function

        Friend Function EmitTopLevelThunk(funcName As String) As String
            Dim sig = _functions(funcName)
            Dim parameters As New List(Of IRParameter) From {New IRParameter("env", IRType.Ptr)}
            For i As Integer = 0 To sig.ParameterTypes.Count - 1
                parameters.Add(New IRParameter("w" & i.ToString(CultureInfo.InvariantCulture), IRType.I64))
            Next
            Dim ctx = NewHelperFunction("axm_thunk_top_" & SanitizeName(funcName), IRType.I64, parameters.ToArray())
            Dim args As New List(Of IRValue)()
            For i As Integer = 0 To sig.ParameterTypes.Count - 1
                Dim w = New IRRegister("w" & i.ToString(CultureInfo.InvariantCulture), IRType.I64)
                args.Add(EmitFromWord(ctx, w, sig.ParameterTypes(i)))
            Next
            Dim result As IRValue = Nothing
            If sig.ReturnType.IsVoid Then
                EmitCall(ctx, IRType.Void, New IRGlobalRef(sig.IRName), args)
                EmitRet(ctx, IRConstant.Int(0, 64))
            Else
                result = EmitCall(ctx, sig.ReturnType.IRType, New IRGlobalRef(sig.IRName), args)
                EmitRet(ctx, EmitToWord(ctx, result, sig.ReturnType))
            End If
            Return ctx.Fn.Name
        End Function

        Friend Function EmitOperatorThunk(targetKey As String) As String
            Dim spec As StdOperatorSpec = Nothing
            If Not _opValueSpecs.TryGetValue(targetKey, spec) Then
                Fail(DummySpan(), DiagnosticCodes.IRCompileFailure, "internal error: missing operator value spec for '" & targetKey & "'", Nothing)
            End If
            Dim fnType = spec.FnType
            Dim parameters As New List(Of IRParameter) From {New IRParameter("env", IRType.Ptr)}
            For i As Integer = 0 To fnType.FunctionParameters.Count - 1
                parameters.Add(New IRParameter("w" & i.ToString(CultureInfo.InvariantCulture), IRType.I64))
            Next
            Dim ctx = NewHelperFunction(NextStdHelperName("axm_thunk_op_" & SanitizeName(spec.OpName) & "_"), IRType.I64, parameters.ToArray())
            Dim args As New List(Of IRValue)()
            For i As Integer = 0 To fnType.FunctionParameters.Count - 1
                Dim w = New IRRegister("w" & i.ToString(CultureInfo.InvariantCulture), IRType.I64)
                args.Add(EmitFromWord(ctx, w, fnType.FunctionParameters(i)))
            Next
            Dim result As IRValue
            Dim op = spec.OpName
            Dim rt = fnType.FunctionReturn
            Select Case op
                Case "+", "-", "*", "/", "div", "mod"
                    Dim operand = fnType.FunctionParameters(0)
                    If operand.IsRat Then
                        Dim ra = EmitToRatHandle(ctx, args(0), operand)
                        Dim rb = EmitToRatHandle(ctx, args(1), operand)
                        Dim fn = If(op = "+", "axm_rat_add", If(op = "-", "axm_rat_sub", If(op = "*", "axm_rat_mul", "axm_rat_div")))
                        result = CallRuntime(ctx, fn, IRType.I64, ra, rb)
                    ElseIf IsBigIntType(operand) Then
                        Dim fn As String
                        Select Case op
                            Case "+" : fn = "axm_int_add"
                            Case "-" : fn = "axm_int_sub"
                            Case "*" : fn = "axm_int_mul"
                            Case "div" : fn = "axm_int_div"
                            Case "mod" : fn = "axm_int_mod"
                            Case Else : fn = "axm_int_div"
                        End Select
                        result = CallRuntime(ctx, fn, IRType.I64, args(0), args(1))
                    ElseIf op = "div" OrElse op = "mod" Then
                        Dim wantDiv = (op = "div")
                        Dim aWord = EmitToWord(ctx, args(0), operand)
                        Dim bWord = EmitToWord(ctx, args(1), operand)
                        Dim zero = IRConstant.Int(0, 64)
                        Dim remVal = EmitBinary(ctx, IRBinaryOp.SRem, aWord, bWord, IRType.I64)
                        Dim needFix = EmitCompare(ctx, IRCompareOp.SLT, remVal, zero, IRType.I64)
                        Dim adjusted = EmitBinary(ctx, IRBinaryOp.[Add], remVal, EmitSelect(ctx, EmitCompare(ctx, IRCompareOp.SGT, bWord, zero, IRType.I64), zero, EmitBinary(ctx, IRBinaryOp.[Sub], zero, bWord, IRType.I64), IRType.I64), IRType.I64)
                        Dim euclidRem = EmitSelect(ctx, needFix, adjusted, remVal, IRType.I64)
                        Dim wordResult As IRValue
                        If wantDiv Then
                            Dim q0 = EmitBinary(ctx, IRBinaryOp.SDiv, aWord, bWord, IRType.I64)
                            Dim one = IRConstant.Int(1, 64)
                            Dim q1 = EmitBinary(ctx, IRBinaryOp.[Sub], q0, one, IRType.I64)
                            wordResult = EmitSelect(ctx, needFix, q1, q0, IRType.I64)
                        Else
                            wordResult = euclidRem
                        End If
                        result = EmitFromWord(ctx, wordResult, operand)
                    Else
                        result = EmitBuiltinBinaryValue(ctx, op, args(0), args(1), operand)
                    End If
                Case "min", "max"
                    Dim operand = fnType.FunctionParameters(0)
                    If operand.IsRat Then
                        result = CallRuntime(ctx, If(op = "min", "axm_rat_min", "axm_rat_max"), IRType.I64,
                                             EmitToRatHandle(ctx, args(0), operand), EmitToRatHandle(ctx, args(1), operand))
                    ElseIf IsBigIntType(operand) Then
                        result = CallRuntime(ctx, If(op = "min", "axm_int_min", "axm_int_max"), IRType.I64, args(0), args(1))
                    Else
                        Dim isLess = EmitOrderComparison(ctx, If(op = "min", "<=", ">="), args(0), args(1), operand)
                        result = EmitSelect(ctx, isLess, args(0), args(1), operand.IRType)
                    End If
                Case "abs", "neg"
                    Dim operand = fnType.FunctionParameters(0)
                    If operand.IsRat Then
                        result = CallRuntime(ctx, If(op = "neg", "axm_rat_neg", "axm_rat_abs"), IRType.I64, args(0))
                    ElseIf IsBigIntType(operand) Then
                        result = CallRuntime(ctx, If(op = "neg", "axm_int_neg", "axm_int_abs"), IRType.I64, args(0))
                    Else
                        Dim zero As IRValue = If(operand.IsFloat, CType(FloatConstant(0.0, operand.IRType), IRValue), CType(EmitFromWord(ctx, IRConstant.Int(0, 64), operand), IRValue))
                        If op = "neg" Then
                            result = EmitBinary(ctx, If(operand.IsFloat, IRBinaryOp.FSub, IRBinaryOp.[Sub]), zero, args(0), operand.IRType)
                        Else
                            Dim isNeg = EmitOrderComparison(ctx, "<", args(0), zero, operand)
                            Dim negVal = EmitBinary(ctx, If(operand.IsFloat, IRBinaryOp.FSub, IRBinaryOp.[Sub]), zero, args(0), operand.IRType)
                            result = EmitSelect(ctx, isNeg, negVal, args(0), operand.IRType)
                        End If
                    End If
                Case "not"
                    result = EmitBinary(ctx, IRBinaryOp.Xor, args(0), IRConstant.Bool(True), IRType.I1)
                Case "xor", "and", "or"
                    Dim opCode = If(op = "xor", IRBinaryOp.Xor, If(op = "and", IRBinaryOp.And, IRBinaryOp.[Or]))
                    result = EmitBinary(ctx, opCode, args(0), args(1), IRType.I1)
                Case "="
                    result = EmitEqualValues(ctx, args(0), args(1), fnType.FunctionParameters(0))
                Case "!="
                    result = EmitBinary(ctx, IRBinaryOp.Xor, EmitEqualValues(ctx, args(0), args(1), fnType.FunctionParameters(0)), IRConstant.Bool(True), IRType.I1)
                Case "<", "<=", ">", ">="
                    result = EmitOrderComparison(ctx, op, args(0), args(1), fnType.FunctionParameters(0))
                Case "cmp"
                    result = EmitCompareValues(ctx, args(0), args(1), fnType.FunctionParameters(0))
                Case Else
                    Fail(DummySpan(), DiagnosticCodes.IRUnsupported, "operator '" & op & "' cannot be used as a function value by the LLVM backend", Nothing)
                    result = Nothing
            End Select
            EmitRet(ctx, EmitToWord(ctx, result, rt))
            Return ctx.Fn.Name
        End Function

        Private Function EmitBuiltinBinaryValue(ctx As FunctionContext, op As String, a As IRValue, b As IRValue, t As AxType) As IRValue
            Dim isFloat = t.IsFloatLane
            Dim code As IRBinaryOp
            Select Case op
                Case "+" : code = If(isFloat, IRBinaryOp.FAdd, IRBinaryOp.[Add])
                Case "-" : code = If(isFloat, IRBinaryOp.FSub, IRBinaryOp.[Sub])
                Case "*" : code = If(isFloat, IRBinaryOp.FMul, IRBinaryOp.[Mul])
                Case "/" : code = IRBinaryOp.FDiv
                Case Else : code = If(isFloat, IRBinaryOp.FAdd, IRBinaryOp.[Add])
            End Select
            Return EmitBinary(ctx, code, a, b, t.IRType)
        End Function

        ''' <summary>Evaluate &lt;, &lt;=, &gt;, &gt;= on two typed values (IEEE for floats, cmp for others).</summary>
        Friend Function EmitOrderComparison(ctx As FunctionContext, op As String, a As IRValue, b As IRValue, t As AxType) As IRValue
            If t.IsFloatLane AndAlso Not t.IsVector Then
                Dim pred As IRCompareOp
                Select Case op
                    Case "<" : pred = IRCompareOp.OLT
                    Case "<=" : pred = IRCompareOp.OLE
                    Case ">" : pred = IRCompareOp.OGT
                    Case Else : pred = IRCompareOp.OGE
                End Select
                Return EmitCompare(ctx, pred, a, b, t.IRType)
            End If
            Dim cmp = EmitCompareValues(ctx, a, b, t)
            Select Case op
                Case "<"
                    Return EmitCompare(ctx, IRCompareOp.EQ, cmp, IRConstant.Int(0, 32), IRType.I32)
                Case "<="
                    Return EmitCompare(ctx, IRCompareOp.NE, cmp, IRConstant.Int(2, 32), IRType.I32)
                Case ">"
                    Return EmitCompare(ctx, IRCompareOp.EQ, cmp, IRConstant.Int(2, 32), IRType.I32)
                Case Else
                    Return EmitCompare(ctx, IRCompareOp.NE, cmp, IRConstant.Int(0, 32), IRType.I32)
            End Select
        End Function

        Private Shared Function SanitizeName(name As String) As String
            Dim sb As New System.Text.StringBuilder()
            For Each ch In name
                Dim code = AscW(ch)
                Dim ok = (code >= 65 AndAlso code <= 90) OrElse (code >= 97 AndAlso code <= 122) OrElse (code >= 48 AndAlso code <= 57) OrElse code = 95
                If ok Then sb.Append(ch) Else sb.Append("_")
            Next
            Return sb.ToString()
        End Function

    End Class

End Namespace
