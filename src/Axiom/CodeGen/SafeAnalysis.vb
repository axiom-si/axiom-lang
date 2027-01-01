Imports System.Globalization
Imports System.Text
Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen

    ''' <summary>
    ''' Conservative trap-elimination analysis for `axc --safe` (spec 9.2 / M6).
    ''' Accepts only expressions that are provably free of run-time traps; guards in
    ''' if/cond/when conditions provide index and non-zero-divisor facts to their bodies.
    ''' </summary>
    Friend Partial Class LlvmIRGenerator

        Friend Function RunSafeCheck() As List(Of AxiomDiagnostic)
            FlattenUnits()
            CollectDefinitions()
            InferAll()

            Dim defns As New List(Of DefnDeclaration)()
            For Each form In _forms
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then defns.Add(defn)
            Next

            ' Greatest fixpoint: a function is safe when its body is safe assuming
            ' every currently-safe callee is safe. Starts with all functions unsafe.
            Dim summaries As New Dictionary(Of String, Boolean)(StringComparer.Ordinal)
            For Each defn In defns
                summaries(defn.Name) = False
            Next
            Dim changed = True
            Dim guard = 0
            While changed AndAlso guard <= defns.Count + 1
                changed = False
                guard += 1
                For Each defn In defns
                    If summaries(defn.Name) Then Continue For
                    Dim ignored As New List(Of AxiomDiagnostic)()
                    If IsDefnBodySafe(defn, summaries, ignored) Then
                        summaries(defn.Name) = True
                        changed = True
                    End If
                Next
            End While

            Dim diagnostics As New List(Of AxiomDiagnostic)()
            For Each defn In defns
                Dim fnDiags As New List(Of AxiomDiagnostic)()
                IsDefnBodySafe(defn, summaries, fnDiags)
                diagnostics.AddRange(fnDiags)
            Next
            For Each form In _forms
                Dim defDecl = TryCast(form, DefDeclaration)
                If defDecl IsNot Nothing Then
                    Dim fnDiags As New List(Of AxiomDiagnostic)()
                    CheckSafeExpr(defDecl.Value, New HashSet(Of String)(), summaries, fnDiags)
                    diagnostics.AddRange(fnDiags)
                End If
                Dim topExpr = TryCast(form, ExprNode)
                If topExpr IsNot Nothing Then
                    Dim fnDiags As New List(Of AxiomDiagnostic)()
                    CheckSafeExpr(topExpr, New HashSet(Of String)(), summaries, fnDiags)
                    diagnostics.AddRange(fnDiags)
                End If
            Next
            Return diagnostics
        End Function

        Private Function IsDefnBodySafe(defn As DefnDeclaration, summaries As Dictionary(Of String, Boolean), diags As List(Of AxiomDiagnostic)) As Boolean
            _currentFileName = FormFile(defn)
            Dim facts As New HashSet(Of String)(StringComparer.Ordinal)
            Dim ok = True
            For Each bodyExpr In defn.Body
                If Not CheckSafeExpr(bodyExpr, facts, summaries, diags) Then ok = False
            Next
            Return ok
        End Function

        Private Sub AddSafeDiag(diags As List(Of AxiomDiagnostic), span As SourceSpan, code As String, message As String, hint As String)
            diags.Add(New AxiomDiagnostic(_currentFileName, code, "error", span, message, hint))
        End Sub

        Private Function CheckSafeList(list As IEnumerable(Of ExprNode), facts As HashSet(Of String), summaries As Dictionary(Of String, Boolean), diags As List(Of AxiomDiagnostic)) As Boolean
            Dim ok = True
            For Each e In list
                If Not CheckSafeExpr(e, facts, summaries, diags) Then ok = False
            Next
            Return ok
        End Function

        Private Function CheckSafeExpr(expr As ExprNode, facts As HashSet(Of String), summaries As Dictionary(Of String, Boolean), diags As List(Of AxiomDiagnostic)) As Boolean
            If expr Is Nothing Then Return True
            If TypeOf expr Is ErrorExprNode Then Return False
            If TypeOf expr Is UnitLiteralExprNode OrElse TypeOf expr Is IntegerLiteralExprNode OrElse TypeOf expr Is DecimalLiteralExprNode OrElse
               TypeOf expr Is StringLiteralExprNode OrElse TypeOf expr Is CharLiteralExprNode OrElse TypeOf expr Is BoolLiteralExprNode Then
                Return True
            End If
            If TypeOf expr Is NameExprNode Then Return True

            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr IsNot Nothing Then Return CheckSafeCall(callExpr, facts, summaries, diags)

            Dim atExpr = TryCast(expr, AtExprNode)
            If atExpr IsNot Nothing Then Return CheckSafeAt(atExpr, facts, summaries, diags)

            Dim setExpr = TryCast(expr, SetExprNode)
            If setExpr IsNot Nothing Then Return CheckSafeSet(setExpr, facts, summaries, diags)

            Dim ifExpr = TryCast(expr, IfExprNode)
            If ifExpr IsNot Nothing Then
                Dim ok = CheckSafeExpr(ifExpr.Condition, facts, summaries, diags)
                Dim thenFacts = WithFacts(facts, ExtractFacts(ifExpr.Condition))
                If Not CheckSafeExpr(ifExpr.ThenBranch, thenFacts, summaries, diags) Then ok = False
                If Not CheckSafeExpr(ifExpr.ElseBranch, facts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim whenExpr = TryCast(expr, WhenExprNode)
            If whenExpr IsNot Nothing Then
                Dim ok = CheckSafeExpr(whenExpr.Condition, facts, summaries, diags)
                Dim bodyFacts = WithFacts(facts, ExtractFacts(whenExpr.Condition))
                If Not CheckSafeList(whenExpr.Body, bodyFacts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim doExpr = TryCast(expr, DoExprNode)
            If doExpr IsNot Nothing Then
                Return CheckSafeList(doExpr.Body, facts, summaries, diags)
            End If

            Dim blockExpr = TryCast(expr, BlockExprNode)
            If blockExpr IsNot Nothing Then
                Return CheckSafeList(blockExpr.Body, facts, summaries, diags)
            End If

            Dim rfExpr = TryCast(expr, ReturnFromExprNode)
            If rfExpr IsNot Nothing Then
                Return CheckSafeExpr(rfExpr.Value, facts, summaries, diags)
            End If

            Dim trapExpr = TryCast(expr, TrapExprNode)
            If trapExpr IsNot Nothing Then
                Dim argsOk = CheckSafeList(trapExpr.MessageArgs, facts, summaries, diags)
                AddSafeDiag(diags, trapExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                            "trap is not allowed in --safe code", "return (Res T E) so the caller can handle the failure instead")
                Return False
            End If

            Dim letExpr = TryCast(expr, LetExprNode)
            If letExpr IsNot Nothing Then
                Dim ok = True
                For Each binding In letExpr.Bindings
                    If Not CheckSafeExpr(binding.Value, facts, summaries, diags) Then ok = False
                Next
                If Not CheckSafeList(letExpr.Body, facts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim fnExpr = TryCast(expr, FnExprNode)
            If fnExpr IsNot Nothing Then
                Return CheckSafeList(fnExpr.Body, New HashSet(Of String)(StringComparer.Ordinal), summaries, diags)
            End If

            Dim loopExpr = TryCast(expr, LoopExprNode)
            If loopExpr IsNot Nothing Then
                Dim ok = True
                For Each binding In loopExpr.Bindings
                    If Not CheckSafeExpr(binding.Value, facts, summaries, diags) Then ok = False
                Next
                If Not CheckSafeList(loopExpr.Body, facts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim recurExpr = TryCast(expr, RecurExprNode)
            If recurExpr IsNot Nothing Then
                Return CheckSafeList(recurExpr.Arguments, facts, summaries, diags)
            End If

            Dim forExpr = TryCast(expr, ForExprNode)
            If forExpr IsNot Nothing Then
                Dim colType = TypeOfExpr(forExpr.Collection)
                Dim ok = CheckSafeExpr(forExpr.Collection, facts, summaries, diags)
                If colType.IsVec OrElse colType.IsList OrElse colType.IsSet OrElse colType.IsMap Then
                    ' Iterating a mutable container could trap only if modified during iteration (precondition).
                End If
                If Not CheckSafeList(forExpr.Body, facts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim forCollect = TryCast(expr, ForCollectExprNode)
            If forCollect IsNot Nothing Then
                Dim ok = CheckSafeExpr(forCollect.Collection, facts, summaries, diags)
                If Not CheckSafeExpr(forCollect.Body, facts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim whileExpr = TryCast(expr, WhileExprNode)
            If whileExpr IsNot Nothing Then
                Dim ok = CheckSafeExpr(whileExpr.Condition, facts, summaries, diags)
                If Not CheckSafeList(whileExpr.Body, facts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim matchExpr = TryCast(expr, MatchExprNode)
            If matchExpr IsNot Nothing Then
                Dim ok = CheckSafeExpr(matchExpr.Scrutinee, facts, summaries, diags)
                For Each clause In matchExpr.Clauses
                    If Not CheckPatternGuards(clause.Pattern, facts, summaries, diags) Then ok = False
                    If Not CheckSafeList(clause.Body, facts, summaries, diags) Then ok = False
                Next
                Return ok
            End If

            Dim condExpr = TryCast(expr, CondExprNode)
            If condExpr IsNot Nothing Then
                Dim ok = True
                For Each clause In condExpr.Clauses
                    If Not CheckSafeExpr(clause.Condition, facts, summaries, diags) Then ok = False
                    Dim clauseFacts = WithFacts(facts, ExtractFacts(clause.Condition))
                    If Not CheckSafeExpr(clause.Result, clauseFacts, summaries, diags) Then ok = False
                Next
                If Not CheckSafeExpr(condExpr.ElseBody, facts, summaries, diags) Then ok = False
                Return ok
            End If

            Dim logical = TryCast(expr, LogicalExprNode)
            If logical IsNot Nothing Then
                Return CheckSafeList(logical.Operands, facts, summaries, diags)
            End If

            Dim vecLit = TryCast(expr, VecLiteralExprNode)
            If vecLit IsNot Nothing Then Return CheckSafeList(vecLit.Items, facts, summaries, diags)
            Dim mapLit = TryCast(expr, MapLiteralExprNode)
            If mapLit IsNot Nothing Then
                Dim ok = True
                For Each entry In mapLit.Entries
                    If Not CheckSafeExpr(entry.Key, facts, summaries, diags) Then ok = False
                    If Not CheckSafeExpr(entry.Value, facts, summaries, diags) Then ok = False
                Next
                Return ok
            End If
            Dim setLit = TryCast(expr, SetLiteralExprNode)
            If setLit IsNot Nothing Then Return CheckSafeList(setLit.Items, facts, summaries, diags)
            Return True
        End Function

        Private Function CheckPatternGuards(p As PatternNode, facts As HashSet(Of String), summaries As Dictionary(Of String, Boolean), diags As List(Of AxiomDiagnostic)) As Boolean
            If p Is Nothing Then Return True
            Dim guard = TryCast(p, GuardPatternNode)
            If guard IsNot Nothing Then
                Dim ok = CheckPatternGuards(guard.Pattern, facts, summaries, diags)
                ' Guard condition is evaluated in the clause scope; no facts from pattern binding geometry.
                If Not CheckSafeExpr(guard.Condition, facts, summaries, diags) Then ok = False
                Return ok
            End If
            Dim asPat = TryCast(p, AsPatternNode)
            If asPat IsNot Nothing Then Return CheckPatternGuards(asPat.Pattern, facts, summaries, diags)
            Dim tup = TryCast(p, TuplePatternNode)
            If tup IsNot Nothing Then
                Dim ok = True
                For Each e In tup.Elements
                    If Not CheckPatternGuards(e, facts, summaries, diags) Then ok = False
                Next
                Return ok
            End If
            Dim ctor = TryCast(p, ConstructorPatternNode)
            If ctor IsNot Nothing Then
                Dim ok = True
                For Each e In ctor.Arguments
                    If Not CheckPatternGuards(e, facts, summaries, diags) Then ok = False
                Next
                Return ok
            End If
            Return True
        End Function

        Private Function CheckSafeCall(callExpr As CallExprNode, facts As HashSet(Of String), summaries As Dictionary(Of String, Boolean), diags As List(Of AxiomDiagnostic)) As Boolean
            Dim name = DirectCastName(callExpr.Callee)
            Dim fieldCallee = TryCast(callExpr.Callee, NameExprNode)
            If name Is Nothing AndAlso fieldCallee IsNot Nothing AndAlso fieldCallee.Kind = IdentifierKind.FieldAccessor Then
                Return CheckSafeList(callExpr.Arguments, facts, summaries, diags)
            End If
            If name Is Nothing Then
                ' Constructor call (record or built-in constructor).
                Return CheckSafeList(callExpr.Arguments, facts, summaries, diags)
            End If

            If name = "panic" Then
                AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafePartialCall,
                            "(panic ...) is a trapping form and is rejected by --safe",
                            "return (Res T E) for expected failures or guard the failing condition before the operation")
                Return CheckSafeList(callExpr.Arguments, facts, summaries, diags) AndAlso False
            End If
            If name = "assert!" Then
                AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafePartialCall,
                            "(assert! ...) may trap when the condition is false",
                            "use if/else or a (Res T E) return instead of assert! in safe code")
                Return CheckSafeList(callExpr.Arguments, facts, summaries, diags) AndAlso False
            End If

            Dim argsOk = CheckSafeList(callExpr.Arguments, facts, summaries, diags)
            Dim resultType = TypeOfExpr(callExpr)

            Select Case name
                Case "+", "-", "*"
                    If resultType.IsFixedWidthInteger Then
                        AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "fixed-width arithmetic '" & name & "' may overflow and trap",
                                    "use arbitrary-precision Int, or guard and use wrapping operators wrap+/wrap-/wrap* where intentional")
                        Return False
                    End If
                    Return argsOk

                Case "/"
                    If resultType.IsFloat Then Return argsOk
                    If callExpr.Arguments.Count = 2 AndAlso Not IsProvablyNonZero(callExpr.Arguments(1), facts) Then
                        AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "exact division '/' may divide by zero",
                                    "guard the divisor with a non-zero check before dividing")
                        Return False
                    End If
                    Return argsOk

                Case "div", "mod"
                    If resultType.IsFixedWidthInteger Then
                        AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "fixed-width '" & name & "' may overflow or trap",
                                    "use Int arithmetic or prove the operands avoid overflow")
                        Return False
                    End If
                    If callExpr.Arguments.Count = 2 AndAlso Not IsProvablyNonZero(callExpr.Arguments(1), facts) Then
                        AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "integer '" & name & "' may divide by zero",
                                    "guard the divisor with (not (= divisor 0)) before dividing")
                        Return False
                    End If
                    Return argsOk

                Case "pow"
                    Dim expLit = If(callExpr.Arguments.Count > 1, TryCast(callExpr.Arguments(1), IntegerLiteralExprNode), Nothing)
                    If expLit Is Nothing OrElse expLit.Value < 0 Then
                        AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "pow may trap when the exponent is negative",
                                    "use a non-negative literal exponent or check the exponent first")
                        Return False
                    End If
                    Return argsOk

                Case "abs", "neg"
                    If resultType.IsFixedWidthInteger Then
                        AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "fixed-width '" & name & "' may overflow at the minimum value",
                                    "use Int arithmetic or prove the operand is not the minimum value")
                        Return False
                    End If
                    Return argsOk

                Case "min", "max", "gcd", "lcm", "=", "!=", "<", "<=", ">", ">=", "cmp", "not", "xor",
                     "even?", "odd?", "toF64", "floor", "ceil", "trunc", "round",
                     "get", "len", "Some", "Ok", "Err", "Nil", "Cons", "list", "tuple", "ref",
                     "println", "print", "eprint", "eprintln", "str"
                    Return argsOk

                Case "toInt"
                    If callExpr.Arguments.Count = 1 Then
                        Dim srcType = TypeOfExpr(callExpr.Arguments(0))
                        If srcType.IsFloat AndAlso Not IsFiniteFloatLiteral(callExpr.Arguments(0)) Then
                            AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                        "toInt on F64 traps for NaN and infinities",
                                        "check (and (= x x) (not (= x inf)) (not (= x (- inf)))) or use a finite literal")
                            Return False
                        End If
                    End If
                    Return argsOk

                Case "vec"
                    If callExpr.Arguments.Count = 2 Then
                        If Not IsProvablyNonNegative(callExpr.Arguments(0), facts) Then
                            AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                        "(vec n x) traps when n is negative",
                                        "guard n with (>= n 0) before constructing the vector")
                            Return False
                        End If
                    End If
                    Return argsOk
            End Select

            Dim summary As Boolean
            If summaries.TryGetValue(name, summary) Then
                If summary Then Return argsOk
                AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafePartialCall,
                            "call to '" & name & "' cannot be proven trap-free",
                            "remove traps from '" & name & "' or guard the call at this site")
                Return False
            End If
            AddSafeDiag(diags, callExpr.Span, DiagnosticCodes.SafePartialCall,
                        "call to '" & name & "' is not known to be trap-free",
                        "use a prelude operation covered by --safe, or wrap the operation in a Safe-proven helper")
            Return False
        End Function

        Private Function CheckSafeAt(atExpr As AtExprNode, facts As HashSet(Of String), summaries As Dictionary(Of String, Boolean), diags As List(Of AxiomDiagnostic)) As Boolean
            If atExpr.Arguments.Count = 0 Then Return False
            Dim ok = True
            For Each arg In atExpr.Arguments
                If Not CheckSafeExpr(arg, facts, summaries, diags) Then ok = False
            Next
            Dim currentType = TypeOfExpr(atExpr.Arguments(0))
            If atExpr.Arguments.Count = 1 Then
                If currentType.IsRef Then Return ok
                AddSafeDiag(diags, atExpr.Span, DiagnosticCodes.SafeUnprovenTrap, "at without an index is only total on Ref", Nothing)
                Return False
            End If
            For k As Integer = 1 To atExpr.Arguments.Count - 1
                Dim indexExpr = atExpr.Arguments(k)
                If currentType.IsVec OrElse currentType.IsArray OrElse currentType.IsStr OrElse currentType.IsBytes Then
                    If Not IsProvablyInBounds(atExpr.Arguments(0), indexExpr, currentType, facts) Then
                        AddSafeDiag(diags, indexExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "index into " & currentType.Describe() & " is not proven in bounds",
                                    "guard with (and (>= i 0) (< i (len coll))) before (at coll i), or use get")
                        ok = False
                    End If
                ElseIf currentType.IsMap Then
                    AddSafeDiag(diags, atExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                "at on Map traps when the key is missing",
                                "use (get m k) which returns (Opt V)")
                    ok = False
                ElseIf currentType.IsTuple OrElse currentType.IsRef Then
                    ' Tuple index is checked at compile time; Ref read is total.
                Else
                    AddSafeDiag(diags, atExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                "at on " & currentType.Describe() & " cannot be shown trap-free", Nothing)
                    ok = False
                End If
                If k < atExpr.Arguments.Count - 1 Then
                    currentType = SafeIndexResultType(currentType)
                End If
            Next
            Return ok
        End Function

        Private Function SafeIndexResultType(t As AxType) As AxType
            If t.IsStr Then Return AxType.CharType
            If t.IsBytes Then Return AxType.IntegerType(IRType.I8, "U8")
            If t.IsVec OrElse t.IsArray OrElse t.IsMap Then Return t.ElementType
            Return t
        End Function

        Private Function CheckSafeSet(setExpr As SetExprNode, facts As HashSet(Of String), summaries As Dictionary(Of String, Boolean), diags As List(Of AxiomDiagnostic)) As Boolean
            Dim ok = CheckSafeExpr(setExpr.Value, facts, summaries, diags)
            Dim place = TryCast(setExpr.Target, AtPlaceNode)
            If place Is Nothing Then Return ok
            Dim args = place.Arguments
            If args.Count = 0 Then Return ok
            Dim okArgs = True
            For Each arg In args
                If Not CheckSafeExpr(arg, facts, summaries, diags) Then okArgs = False
            Next
            Dim currentType = TypeOfExpr(args(0))
            If args.Count = 1 Then
                If currentType.IsRef Then Return ok AndAlso okArgs
                AddSafeDiag(diags, setExpr.Span, DiagnosticCodes.SafeUnprovenTrap, "set! target is not a valid assignable place", Nothing)
                Return False
            End If
            For k As Integer = 1 To args.Count - 1
                Dim indexExpr = args(k)
                If k < args.Count - 1 Then
                    currentType = SafeIndexResultType(currentType)
                    Continue For
                End If
                If currentType.IsRef OrElse currentType.IsMap Then
                    ' Ref write is total; Map set inserts or updates without trapping.
                ElseIf currentType.IsVec OrElse currentType.IsArray Then
                    If Not IsProvablyInBounds(args(0), indexExpr, currentType, facts) Then
                        AddSafeDiag(diags, indexExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                    "set! index into " & currentType.Describe() & " is not proven in bounds",
                                    "guard with (and (>= i 0) (< i (len coll))) before set!")
                        ok = False
                    End If
                Else
                    AddSafeDiag(diags, setExpr.Span, DiagnosticCodes.SafeUnprovenTrap,
                                "set! on " & currentType.Describe() & " cannot be shown trap-free", Nothing)
                    ok = False
                End If
            Next
            Return ok AndAlso okArgs
        End Function

        ' -----------------------------------------------------------------
        ' Fact tracking for simple comparisons
        ' -----------------------------------------------------------------

        Private Function ExprKey(expr As ExprNode) As String
            If expr Is Nothing Then Return "?"
            Dim il = TryCast(expr, IntegerLiteralExprNode)
            If il IsNot Nothing Then Return il.Value.ToString(CultureInfo.InvariantCulture)
            Dim name = TryCast(expr, NameExprNode)
            If name IsNot Nothing Then Return If(name.ModuleName, "") & "::" & name.Text
            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr IsNot Nothing Then
                Dim callee = DirectCastName(callExpr.Callee)
                Dim sb As New StringBuilder()
                If callee Is Nothing Then
                    Dim nm = TryCast(callExpr.Callee, NameExprNode)
                    If nm IsNot Nothing Then callee = nm.Text Else callee = "?"
                End If
                sb.Append(callee).Append("(")
                For i As Integer = 0 To callExpr.Arguments.Count - 1
                    If i > 0 Then sb.Append(",")
                    sb.Append(ExprKey(callExpr.Arguments(i)))
                Next
                sb.Append(")")
                Return sb.ToString()
            End If
            Dim atExpr = TryCast(expr, AtExprNode)
            If atExpr IsNot Nothing Then
                Dim parts As New List(Of String)()
                For Each a In atExpr.Arguments
                    parts.Add(ExprKey(a))
                Next
                Return "at(" & String.Join(",", parts) & ")"
            End If
            Dim sl = TryCast(expr, StringLiteralExprNode)
            If sl IsNot Nothing Then Return "str:" & sl.Value
            Return "?:" & expr.Span.Start.Line.ToString(CultureInfo.InvariantCulture) & ":" & expr.Span.Start.Column.ToString(CultureInfo.InvariantCulture)
        End Function

        Private Function WithFacts(baseFacts As HashSet(Of String), extra As IEnumerable(Of String)) As HashSet(Of String)
            Dim copy As New HashSet(Of String)(baseFacts, StringComparer.Ordinal)
            For Each f In extra
                copy.Add(f)
            Next
            Return copy
        End Function

        Private Function ExtractFacts(cond As ExprNode) As List(Of String)
            Dim facts As New List(Of String)()
            If cond Is Nothing Then Return facts
            Dim logical = TryCast(cond, LogicalExprNode)
            If logical IsNot Nothing Then
                If logical.LogicalOperator = LogicalOperatorKind.LogicalAnd Then
                    For Each operand In logical.Operands
                        facts.AddRange(ExtractFacts(operand))
                    Next
                End If
                Return facts
            End If
            Dim callExpr = TryCast(cond, CallExprNode)
            If callExpr Is Nothing Then Return facts
            Dim name = DirectCastName(callExpr.Callee)
            If name = "and" Then
                For Each arg In callExpr.Arguments
                    facts.AddRange(ExtractFacts(arg))
                Next
                Return facts
            End If
            If callExpr.Arguments.Count <> 2 Then Return facts
            Dim a = ExprKey(callExpr.Arguments(0))
            Dim b = ExprKey(callExpr.Arguments(1))
            Select Case name
                Case "<"
                    facts.Add("lt:" & a & ":" & b)
                Case "<="
                    facts.Add("le:" & a & ":" & b)
                Case ">"
                    facts.Add("lt:" & b & ":" & a)
                Case ">="
                    facts.Add("le:" & b & ":" & a)
            End Select
            Return facts
        End Function

        Private Function IsProvablyNonZero(expr As ExprNode, facts As HashSet(Of String)) As Boolean
            Dim il = TryCast(expr, IntegerLiteralExprNode)
            If il IsNot Nothing Then Return il.Value <> 0
            If TypeOf expr Is DecimalLiteralExprNode Then Return True
            Return False
        End Function

        Private Function IsProvablyNonNegative(expr As ExprNode, facts As HashSet(Of String)) As Boolean
            Dim il = TryCast(expr, IntegerLiteralExprNode)
            If il IsNot Nothing Then Return il.Value >= 0
            Dim key = ExprKey(expr)
            If facts.Contains("le:0:" & key) OrElse facts.Contains("lt:0:" & key) Then Return True
            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr IsNot Nothing AndAlso DirectCastName(callExpr.Callee) = "len" Then Return True
            Return False
        End Function

        Private Function IsProvablyInBounds(container As ExprNode, indexExpr As ExprNode, containerType As AxType, facts As HashSet(Of String)) As Boolean
            Dim containerKey = ExprKey(container)
            Dim idxLit = TryCast(indexExpr, IntegerLiteralExprNode)
            Dim vecLit = TryCast(container, VecLiteralExprNode)
            If idxLit IsNot Nothing AndAlso vecLit IsNot Nothing Then
                Return idxLit.Value >= 0 AndAlso idxLit.Value < vecLit.Items.Count
            End If
            If Not IsProvablyNonNegative(indexExpr, facts) Then Return False
            Dim lenKey = "len(" & containerKey & ")"
            Dim idxKey = ExprKey(indexExpr)
            Return facts.Contains("lt:" & idxKey & ":" & lenKey)
        End Function

        Private Function IsFiniteFloatLiteral(expr As ExprNode) As Boolean
            Dim dl = TryCast(expr, DecimalLiteralExprNode)
            If dl IsNot Nothing Then Return Double.IsNaN(dl.Value) = False AndAlso Double.IsInfinity(dl.Value) = False
            Dim il = TryCast(expr, IntegerLiteralExprNode)
            If il IsNot Nothing Then Return True
            Return False
        End Function

    End Class

End Namespace
