Imports System.Text
Imports Axiom.CodeGen.Annotations
Imports Axiom.Diagnostics
Imports Axiom.Syntax

Namespace CodeGen.Verification

    ''' <summary>Compile-time validation of self-verification annotations (T2005 on malformed claims).</summary>
    Public NotInheritable Class AnnotationVerifier

        Public Shared ReadOnly SemanticNames As New HashSet(Of String)(StringComparer.Ordinal) From {
            "invariant", "shape", "gradcheck", "property", "pure"
        }

        Public Shared Sub Validate(units As IList(Of KeyValuePair(Of String, ProgramNode)), diags As DiagnosticBag)
            For Each unit In units
                If unit.Value Is Nothing Then Continue For
                ValidateForms(unit.Value.Forms, unit.Key, diags)
            Next
        End Sub

        Private Shared Sub ValidateForms(forms As IEnumerable(Of AstNode), fileName As String, diags As DiagnosticBag)
            If forms Is Nothing Then Return
            For Each form In forms
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then
                    ValidateDefn(defn, fileName, diags)
                    Continue For
                End If
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then ValidateForms(modDecl.Forms, fileName, diags)
            Next
        End Sub

        Private Shared Sub ValidateDefn(defn As DefnDeclaration, fileName As String, diags As DiagnosticBag)
            For Each ann In defn.Annotations
                Select Case ann.Name
                    Case "invariant" : ValidateInvariant(ann, defn, Nothing, diags)
                    Case "shape" : ValidateShape(ann, defn, diags)
                    Case "gradcheck" : ValidateGradcheck(ann, defn, diags)
                    Case "property" : ValidateProperty(ann, defn, diags)
                    Case "pure" : ' no argument validation needed
                End Select
            Next
            For Each p In defn.Parameters
                For Each ann In p.Annotations
                    If String.Equals(ann.Name, "invariant", StringComparison.Ordinal) Then
                        ValidateInvariant(ann, defn, p, diags)
                    ElseIf SemanticNames.Contains(ann.Name) Then
                        diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                                       "[@" & ann.Name & "] is only valid on a defn, not on a parameter",
                                       "move [@" & ann.Name & "] above (defn " & defn.Name & " ...)")
                    End If
                Next
            Next
        End Sub

        Private Shared Sub ValidateInvariant(ann As AnnotationNode, defn As DefnDeclaration, param As ParameterNode, diags As DiagnosticBag)
            If ann.Arguments.Count <> 1 OrElse Not (TypeOf ann.Arguments(0) Is String) Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                               "[@invariant] requires exactly one string argument containing a Bool expression",
                               "example: [@invariant ""(>= (len x) 0)""]")
                Return
            End If
            Dim exprText = DirectCast(ann.Arguments(0), String)
            If Not ValidateExpressionParses(exprText, ann.Span, diags, "invariant") Then Return
            If param Is Nothing Then
                Dim hasResultRef = exprText.Contains("result")
                Dim hasParamRef = False
                For Each p In defn.Parameters
                    If exprText.Contains(p.Name) Then hasParamRef = True
                Next
                If Not hasResultRef AndAlso Not hasParamRef Then
                    diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                                   "[@invariant] on defn '" & defn.Name & "' references neither 'result' nor any parameter",
                                   "use 'result' for the return value or a parameter name in the expression")
                End If
            Else
                If Not exprText.Contains(param.Name) Then
                    diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                                   "[@invariant] on parameter '" & param.Name & "' does not reference that parameter",
                                   "write the claim over '" & param.Name & "'")
                End If
            End If
        End Sub

        Private Shared Sub ValidateShape(ann As AnnotationNode, defn As DefnDeclaration, diags As DiagnosticBag)
            If ann.Arguments.Count = 0 Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                               "[@shape] requires at least one spec string",
                               "example: [@shape ""x [n d]""]")
                Return
            End If
            For Each arg In ann.Arguments
                If Not (TypeOf arg Is String) Then
                    diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                                   "[@shape] arguments must be strings", "example: [@shape ""x [n d]""]")
                    Continue For
                End If
                Dim spec = DirectCast(arg, String)
                Dim bracketIdx = spec.IndexOf "["c
                If bracketIdx <= 0 OrElse Not spec.Contains "]"c Then
                    diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                                   "[@shape] spec '" & spec & "' must be 'param [dim1 dim2 ...]'",
                                   "example: [@shape ""x [n d]""]")
                    Continue For
                End If
                Dim paramName = spec.Substring(0, bracketIdx).Trim()
                Dim found As Boolean = False
                For Each p In defn.Parameters
                    If String.Equals(p.Name, paramName, StringComparison.Ordinal) Then found = True
                Next
                If Not found Then
                    diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                                   "[@shape] spec references unknown parameter '" & paramName & "'",
                                   "use a parameter of (defn " & defn.Name & " ...)")
                End If
            Next
        End Sub

        Private Shared Sub ValidateGradcheck(ann As AnnotationNode, defn As DefnDeclaration, diags As DiagnosticBag)
            If ann.Arguments.Count <> 2 Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                               "[@gradcheck] requires exactly two arguments: loss function name and tolerance",
                               "example: [@gradcheck ""my_loss"" 1.0e-5]")
                Return
            End If
            If Not (TypeOf ann.Arguments(0) Is String) Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                               "[@gradcheck] first argument must be a string naming the loss function",
                               "example: [@gradcheck ""my_loss"" 1.0e-5]")
            End If
            If Not (TypeOf ann.Arguments(1) Is Double OrElse TypeOf ann.Arguments(1) Is String) Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                               "[@gradcheck] second argument must be a numeric tolerance",
                               "example: [@gradcheck ""my_loss"" 1.0e-5]")
            End If
        End Sub

        Private Shared Sub ValidateProperty(ann As AnnotationNode, defn As DefnDeclaration, diags As DiagnosticBag)
            If ann.Arguments.Count < 1 OrElse Not (TypeOf ann.Arguments(0) Is String) Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, ann.Span,
                               "[@property] requires a string argument containing a Bool expression",
                               "example: [@property ""(>= (div a b) 0)""]")
                Return
            End If
            Dim exprText = DirectCast(ann.Arguments(0), String)
            ValidateExpressionParses(exprText, ann.Span, diags, "property")
        End Sub

        Private Shared Function ValidateExpressionParses(exprText As String, span As SourceSpan, diags As DiagnosticBag, kind As String) As Boolean
            If String.IsNullOrWhiteSpace(exprText) Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, span,
                               "[@" & kind & "] expression is empty",
                               "write a well-formed AXIOM Bool expression")
                Return False
            End If
            Dim parsed = AxiomParser.Parse(exprText, "<annotation>")
            If parsed.HasErrors Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, span,
                               "[@" & kind & "] expression does not parse: " & exprText,
                               "write a well-formed AXIOM expression; run axc parse on the expression to see the syntax error")
                Return False
            End If
            If parsed.Program.Forms.Count <> 1 OrElse TypeOf parsed.Program.Forms(0) IsNot ExprNode Then
                diags.AddError(DiagnosticCodes.AnnotationExpressionInvalid, span,
                               "[@" & kind & "] must be a single expression, not a definition",
                               "example: [@invariant ""(>= (len x) 0)""]")
                Return False
            End If
            Return True
        End Function

    End Class

    ''' <summary>Static purity analysis: computes the set of function names that have no effects.</summary>
    Public NotInheritable Class PurityAnalysis

        Private Shared ReadOnly ImpureBuiltins As New HashSet(Of String)(StringComparer.Ordinal) From {
            "panic", "trap", "assert!", "assert=", "assert_close!",
            "print", "println", "eprint", "eprintln",
            "read_int", "read_line", "read_bytes",
            "write_file", "read_file", "rng"
        }

        ''' <summary>Returns the set of defn names that are pure (no set!, no ! calls, no IO/trap, and only call pure functions).</summary>
        Public Shared Function Analyze(units As IList(Of KeyValuePair(Of String, ProgramNode))) As HashSet(Of String)
            Dim callees As New Dictionary(Of String, HashSet(Of String))(StringComparer.Ordinal)
            Dim directImpure As New HashSet(Of String)(StringComparer.Ordinal)
            For Each unit In units
                If unit.Value Is Nothing Then Continue For
                CollectCalls(unit.Value.Forms, callees, directImpure)
            Next
            Dim impure As New HashSet(Of String)(StringComparer.Ordinal)
            For Each name In directImpure : impure.Add(name) : Next
            Dim changed As Boolean = True
            While changed
                changed = False
                For Each kvp In callees
                    If impure.Contains(kvp.Key) Then Continue For
                    For Each callee In kvp.Value
                        If impure.Contains(callee) Then
                            impure.Add(kvp.Key) : changed = True : Exit For
                        End If
                    Next
                Next
            End While
            Dim pure As New HashSet(Of String)(StringComparer.Ordinal)
            For Each name In callees.Keys
                If Not impure.Contains(name) Then pure.Add(name)
            Next
            Return pure
        End Function

        Private Shared Sub CollectCalls(forms As IEnumerable(Of AstNode), callees As Dictionary(Of String, HashSet(Of String)), directImpure As HashSet(Of String))
            If forms Is Nothing Then Return
            For Each form In forms
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then
                    Dim fnCallees As New HashSet(Of String)(StringComparer.Ordinal)
                    Dim fnImpure As Boolean = False
                    For Each bodyExpr In defn.Body
                        WalkExpr(bodyExpr,
                                 Sub(e)
                                     If TypeOf e Is SetExprNode Then fnImpure = True
                                     Dim callN = TryCast(e, CallExprNode)
                                     If callN IsNot Nothing Then
                                         Dim nameN = TryCast(callN.Callee, NameExprNode)
                                         If nameN IsNot Nothing Then
                                             Dim calleeName = nameN.Text
                                             If ImpureBuiltins.Contains(calleeName) OrElse calleeName.EndsWith("!", StringComparison.Ordinal) Then
                                                 fnImpure = True
                                             Else
                                                 fnCallees.Add(calleeName)
                                             End If
                                         End If
                                     End If
                                     Dim trapN = TryCast(e, TrapExprNode)
                                     If trapN IsNot Nothing Then fnImpure = True
                                 End Sub)
                    Next
                    If fnImpure Then directImpure.Add(defn.Name)
                    callees(defn.Name) = fnCallees
                    Continue For
                End If
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then CollectCalls(modDecl.Forms, callees, directImpure)
            Next
        End Sub

        Private Shared Sub WalkExpr(e As ExprNode, action As Action(Of ExprNode))
            If e Is Nothing Then Return
            action(e)
            Dim callN = TryCast(e, CallExprNode)
            If callN IsNot Nothing Then
                WalkExpr(callN.Callee, action)
                For Each a In callN.Arguments : WalkExpr(a, action) : Next
                Return
            End If
            Dim atN = TryCast(e, AtExprNode)
            If atN IsNot Nothing Then
                For Each a In atN.Arguments : WalkExpr(a, action) : Next
                Return
            End If
            Dim ifN = TryCast(e, IfExprNode)
            If ifN IsNot Nothing Then
                WalkExpr(ifN.Condition, action) : WalkExpr(ifN.ThenBranch, action) : WalkExpr(ifN.ElseBranch, action)
                Return
            End If
            Dim whenN = TryCast(e, WhenExprNode)
            If whenN IsNot Nothing Then
                WalkExpr(whenN.Condition, action)
                For Each b In whenN.Body : WalkExpr(b, action) : Next
                Return
            End If
            Dim doN = TryCast(e, DoExprNode)
            If doN IsNot Nothing Then
                For Each b In doN.Body : WalkExpr(b, action) : Next
                Return
            End If
            Dim blockN = TryCast(e, BlockExprNode)
            If blockN IsNot Nothing Then
                For Each b In blockN.Body : WalkExpr(b, action) : Next
                Return
            End If
            Dim rfN = TryCast(e, ReturnFromExprNode)
            If rfN IsNot Nothing Then WalkExpr(rfN.Value, action) : Return
            Dim trapN = TryCast(e, TrapExprNode)
            If trapN IsNot Nothing Then
                For Each a In trapN.MessageArgs : WalkExpr(a, action) : Next
                Return
            End If
            Dim letN = TryCast(e, LetExprNode)
            If letN IsNot Nothing Then
                For Each b In letN.Bindings : WalkExpr(b.Value, action) : Next
                For Each b In letN.Body : WalkExpr(b, action) : Next
                Return
            End If
            Dim loopN = TryCast(e, LoopExprNode)
            If loopN IsNot Nothing Then
                For Each b In loopN.Bindings : WalkExpr(b.Value, action) : Next
                For Each b In loopN.Body : WalkExpr(b, action) : Next
                Return
            End If
            Dim recurN = TryCast(e, RecurExprNode)
            If recurN IsNot Nothing Then
                For Each a In recurN.Arguments : WalkExpr(a, action) : Next
                Return
            End If
            Dim forN = TryCast(e, ForExprNode)
            If forN IsNot Nothing Then
                WalkExpr(forN.Collection, action)
                For Each b In forN.Body : WalkExpr(b, action) : Next
                Return
            End If
            Dim forCN = TryCast(e, ForCollectExprNode)
            If forCN IsNot Nothing Then
                WalkExpr(forCN.Collection, action) : WalkExpr(forCN.Body, action)
                Return
            End If
            Dim whileN = TryCast(e, WhileExprNode)
            If whileN IsNot Nothing Then
                WalkExpr(whileN.Condition, action)
                For Each b In whileN.Body : WalkExpr(b, action) : Next
                Return
            End If
            Dim matchN = TryCast(e, MatchExprNode)
            If matchN IsNot Nothing Then
                WalkExpr(matchN.Scrutinee, action)
                For Each cl In matchN.Clauses
                    For Each b In cl.Body : WalkExpr(b, action) : Next
                Next
                Return
            End If
            Dim condN = TryCast(e, CondExprNode)
            If condN IsNot Nothing Then
                For Each cl In condN.Clauses
                    WalkExpr(cl.Condition, action) : WalkExpr(cl.Result, action)
                Next
                For Each b In condN.ElseBody : WalkExpr(b, action) : Next
                Return
            End If
            Dim logicalN = TryCast(e, LogicalExprNode)
            If logicalN IsNot Nothing Then
                For Each a In logicalN.Operands : WalkExpr(a, action) : Next
                Return
            End If
            Dim setN = TryCast(e, SetExprNode)
            If setN IsNot Nothing Then WalkExpr(setN.Value, action)
        End Sub

    End Class

End Namespace
