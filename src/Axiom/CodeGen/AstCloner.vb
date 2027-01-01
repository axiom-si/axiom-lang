Imports Axiom.Syntax

Namespace CodeGen

    ''' <summary>Deep AST cloner used to monomorphize let-bound polymorphic lambdas per instantiation.</summary>
    Friend NotInheritable Class AstCloner

        Public Shared Function CloneExpr(e As ExprNode) As ExprNode
            If e Is Nothing Then Return Nothing
            If TypeOf e Is UnitLiteralExprNode Then Return DirectCast(e, UnitLiteralExprNode)
            Dim nl = TryCast(e, NameExprNode) : If nl IsNot Nothing Then Return New NameExprNode(nl.Text, nl.Kind, nl.ModuleName, nl.MemberName, nl.Span)
            Dim il = TryCast(e, IntegerLiteralExprNode) : If il IsNot Nothing Then Return New IntegerLiteralExprNode(il.Value, il.Suffix, il.RawText, il.Span)
            Dim dl = TryCast(e, DecimalLiteralExprNode) : If dl IsNot Nothing Then Return New DecimalLiteralExprNode(dl.Value, dl.Suffix, dl.RawText, dl.Span)
            Dim sl = TryCast(e, StringLiteralExprNode) : If sl IsNot Nothing Then Return New StringLiteralExprNode(sl.Value, sl.RawText, sl.Span)
            Dim cl = TryCast(e, CharLiteralExprNode) : If cl IsNot Nothing Then Return New CharLiteralExprNode(cl.Value, cl.CodePoint, cl.RawText, cl.Span)
            Dim bl = TryCast(e, BoolLiteralExprNode) : If bl IsNot Nothing Then Return New BoolLiteralExprNode(bl.Value, bl.RawText, bl.Span)
            Dim errE = TryCast(e, ErrorExprNode) : If errE IsNot Nothing Then Return New ErrorExprNode(errE.Reason, errE.Span)
            Dim callE = TryCast(e, CallExprNode)
            If callE IsNot Nothing Then
                Dim clonedArgs = CloneExprList(callE.Arguments)
                Dim clonedCall As New CallExprNode(CloneExpr(callE.Callee), clonedArgs, callE.Span)
                For i As Integer = 0 To callE.NamedArguments.Count - 1
                    clonedCall.NamedArguments.Add(New NamedArgumentNode(callE.NamedArguments(i).Name, clonedArgs(i)))
                Next
                Return clonedCall
            End If
            Dim atE = TryCast(e, AtExprNode)
            If atE IsNot Nothing Then Return New AtExprNode(CloneExprList(atE.Arguments), atE.Span)
            Dim ifE = TryCast(e, IfExprNode)
            If ifE IsNot Nothing Then Return New IfExprNode(CloneExpr(ifE.Condition), CloneExpr(ifE.ThenBranch), CloneExpr(ifE.ElseBranch), ifE.Span)
            Dim whenE = TryCast(e, WhenExprNode)
            If whenE IsNot Nothing Then Return New WhenExprNode(CloneExpr(whenE.Condition), CloneExprList(whenE.Body), whenE.Span)
            Dim doE = TryCast(e, DoExprNode)
            If doE IsNot Nothing Then Return New DoExprNode(CloneExprList(doE.Body), doE.Span)
            Dim blockE = TryCast(e, BlockExprNode)
            If blockE IsNot Nothing Then Return New BlockExprNode(blockE.Label, CloneExprList(blockE.Body), blockE.Span)
            Dim rfE = TryCast(e, ReturnFromExprNode)
            If rfE IsNot Nothing Then Return New ReturnFromExprNode(rfE.Label, CloneExpr(rfE.Value), rfE.Span)
            Dim trapE = TryCast(e, TrapExprNode)
            If trapE IsNot Nothing Then Return New TrapExprNode(trapE.Code, CloneExprList(trapE.MessageArgs), trapE.Span)
            Dim letE = TryCast(e, LetExprNode)
            If letE IsNot Nothing Then
                Dim bs As New List(Of BindingNode)()
                For Each b In letE.Bindings
                    bs.Add(New BindingNode(b.Name, b.TypeAnnotation, CloneExpr(b.Value), b.Span, b.IsRebind))
                Next
                Return New LetExprNode(bs, CloneExprList(letE.Body), letE.Span)
            End If
            Dim fnE = TryCast(e, FnExprNode)
            If fnE IsNot Nothing Then
                Dim ps As New List(Of ParameterNode)()
                For Each p In fnE.Parameters
                    ps.Add(New ParameterNode(p.Name, p.TypeAnnotation, p.Span))
                Next
                Return New FnExprNode(ps, fnE.ReturnType, CloneExprList(fnE.Body), fnE.Span)
            End If
            Dim loopE = TryCast(e, LoopExprNode)
            If loopE IsNot Nothing Then
                Dim bs2 As New List(Of BindingNode)()
                For Each b In loopE.Bindings
                    bs2.Add(New BindingNode(b.Name, b.TypeAnnotation, CloneExpr(b.Value), b.Span, b.IsRebind))
                Next
                Return New LoopExprNode(bs2, CloneExprList(loopE.Body), loopE.Span)
            End If
            Dim recurE = TryCast(e, RecurExprNode)
            If recurE IsNot Nothing Then Return New RecurExprNode(CloneExprList(recurE.Arguments), recurE.Span)
            Dim forE = TryCast(e, ForExprNode)
            If forE IsNot Nothing Then Return New ForExprNode(ClonePattern(forE.Pattern), CloneExpr(forE.Collection), CloneExprList(forE.Body), forE.Span)
            Dim forCE = TryCast(e, ForCollectExprNode)
            If forCE IsNot Nothing Then Return New ForCollectExprNode(ClonePattern(forCE.Pattern), CloneExpr(forCE.Collection), CloneExpr(forCE.Body), forCE.Span)
            Dim whileE = TryCast(e, WhileExprNode)
            If whileE IsNot Nothing Then Return New WhileExprNode(CloneExpr(whileE.Condition), CloneExprList(whileE.Body), whileE.Span)
            Dim matchE = TryCast(e, MatchExprNode)
            If matchE IsNot Nothing Then
                Dim cl2 As New List(Of MatchClauseNode)()
                For Each c In matchE.Clauses
                    cl2.Add(New MatchClauseNode(ClonePattern(c.Pattern), CloneExprList(c.Body), c.Span))
                Next
                Return New MatchExprNode(CloneExpr(matchE.Scrutinee), cl2, matchE.Span)
            End If
            Dim condE = TryCast(e, CondExprNode)
            If condE IsNot Nothing Then
                Dim cs As New List(Of CondClauseNode)()
                For Each c In condE.Clauses
                    cs.Add(New CondClauseNode(CloneExpr(c.Condition), CloneExpr(c.Result), c.Span))
                Next
                Return New CondExprNode(cs, CloneExpr(condE.ElseBody), condE.Span)
            End If
            Dim logE = TryCast(e, LogicalExprNode)
            If logE IsNot Nothing Then Return New LogicalExprNode(logE.LogicalOperator, CloneExprList(logE.Operands), logE.Span)
            Dim setE = TryCast(e, SetExprNode)
            If setE IsNot Nothing Then
                Dim pl = TryCast(setE.Target, AtPlaceNode)
                Dim nt As PlaceNode = If(pl IsNot Nothing, CType(New AtPlaceNode(CloneExprList(pl.Arguments), pl.Span), PlaceNode), setE.Target)
                Return New SetExprNode(nt, CloneExpr(setE.Value), setE.Span)
            End If
            Dim vecE = TryCast(e, VecLiteralExprNode)
            If vecE IsNot Nothing Then Return New VecLiteralExprNode(CloneExprList(vecE.Items), vecE.Span)
            Dim mapE = TryCast(e, MapLiteralExprNode)
            If mapE IsNot Nothing Then
                Dim es As New List(Of MapEntryNode)()
                For Each en In mapE.Entries
                    es.Add(New MapEntryNode(CloneExpr(en.Key), CloneExpr(en.Value), en.Span))
                Next
                Return New MapLiteralExprNode(es, mapE.Span)
            End If
            Dim setLitE = TryCast(e, SetLiteralExprNode)
            If setLitE IsNot Nothing Then Return New SetLiteralExprNode(CloneExprList(setLitE.Items), setLitE.Span)
            Return e
        End Function

        Private Shared Function CloneExprList(list As List(Of ExprNode)) As List(Of ExprNode)
            Dim r As New List(Of ExprNode)()
            If list IsNot Nothing Then
                For Each e In list
                    r.Add(CloneExpr(e))
                Next
            End If
            Return r
        End Function

        Public Shared Function ClonePattern(p As PatternNode) As PatternNode
            If p Is Nothing Then Return Nothing
            If TypeOf p Is WildcardPatternNode Then Return New WildcardPatternNode(p.Span)
            Dim vp = TryCast(p, VariablePatternNode) : If vp IsNot Nothing Then Return New VariablePatternNode(vp.Name, vp.Span)
            Dim lp = TryCast(p, LiteralPatternNode) : If lp IsNot Nothing Then Return New LiteralPatternNode(CloneExpr(lp.Literal), lp.Span)
            Dim cp = TryCast(p, ConstructorPatternNode)
            If cp IsNot Nothing Then
                Dim args As New List(Of PatternNode)()
                For Each a In cp.Arguments : args.Add(ClonePattern(a)) : Next
                Return New ConstructorPatternNode(cp.Name, args, cp.Span)
            End If
            Dim tp = TryCast(p, TuplePatternNode)
            If tp IsNot Nothing Then
                Dim els As New List(Of PatternNode)()
                For Each x In tp.Elements : els.Add(ClonePattern(x)) : Next
                Return New TuplePatternNode(els, tp.Span)
            End If
            Dim ap = TryCast(p, AsPatternNode) : If ap IsNot Nothing Then Return New AsPatternNode(ap.Name, ClonePattern(ap.Pattern), ap.Span)
            Dim gp = TryCast(p, GuardPatternNode) : If gp IsNot Nothing Then Return New GuardPatternNode(ClonePattern(gp.Pattern), CloneExpr(gp.Condition), gp.Span)
            Dim ep = TryCast(p, ErrorPatternNode) : If ep IsNot Nothing Then Return New ErrorPatternNode(ep.Reason, ep.Span)
            Return p
        End Function
    End Class
End Namespace
