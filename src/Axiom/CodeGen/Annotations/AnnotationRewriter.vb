Imports System.Globalization
Imports System.Numerics
Imports System.Reflection
Imports Axiom.Diagnostics
Imports Axiom.Syntax

Namespace CodeGen.Annotations

    ''' <summary>
    ''' Implements the compile-time behavior of AXIOM's 5 .NET-style annotation attributes:
    ''' [@conditional], [@caller_arg], [@caller_file], [@caller_line] and [@caller_member].
    ''' Runs on the parsed AST before type inference and IR emission.
    ''' </summary>
    Public NotInheritable Class AnnotationRewriter
        Private NotInheritable Class CallerParamInfo
            Public Property Index As Integer
            Public Property Kind As String = String.Empty
            Public Property SourceParam As String = String.Empty
        End Class

        Private NotInheritable Class FunctionInfo
            Public Property ConditionalSymbol As String = Nothing
            Public Property TotalParamCount As Integer
            Public Property RequiredParamCount As Integer
            Public Property ParamNames As New List(Of String)()
            Public Property CallerParams As New List(Of CallerParamInfo)()
        End Class

        Private NotInheritable Class RewriteContext
            Public Property FileName As String = String.Empty
            Public Property SourceText As String = String.Empty
            Public Property MemberName As String = String.Empty
        End Class

        Private ReadOnly _functions As New Dictionary(Of String, FunctionInfo)(StringComparer.Ordinal)
        Private ReadOnly _defines As HashSet(Of String)
        Private ReadOnly _diagnostics As DiagnosticBag
        Private Shared ReadOnly CallerNames As New HashSet(Of String)(StringComparer.Ordinal) From {
            "caller_arg", "caller_file", "caller_line", "caller_member"
        }

        Private Sub New(defines As IEnumerable(Of String), diagnostics As DiagnosticBag)
            _defines = New HashSet(Of String)(If(defines Is Nothing, Enumerable.Empty(Of String)(), defines), StringComparer.Ordinal)
            _diagnostics = diagnostics
        End Sub

        ''' <summary>Rewrites the given parsed programs in place and returns True when no annotation diagnostics occurred.</summary>
        Public Shared Function Process(parsedUnits As IEnumerable(Of KeyValuePair(Of String, ProgramNode)),
                                       defines As IEnumerable(Of String), diagnostics As DiagnosticBag) As Boolean
            Dim rewriter As New AnnotationRewriter(defines, diagnostics)
            Dim units As List(Of KeyValuePair(Of String, ProgramNode)) =
                If(parsedUnits Is Nothing, New List(Of KeyValuePair(Of String, ProgramNode))(),
                   New List(Of KeyValuePair(Of String, ProgramNode))(parsedUnits))
            For Each unit In units
                If unit.Value Is Nothing Then Continue For
                rewriter.CollectDefinitions(unit.Value.Forms, unit.Key)
            Next
            For Each unit In units
                If unit.Value Is Nothing Then Continue For
                Dim ctx As New RewriteContext With {
                    .FileName = If(unit.Key, "<memory>"),
                    .SourceText = If(unit.Value.SourceText, String.Empty),
                    .MemberName = String.Empty
                }
                rewriter.RewriteForms(unit.Value.Forms, ctx)
            Next
            Return Not diagnostics.HasErrors
        End Function

        Private Sub RewriteForms(forms As IEnumerable(Of AstNode), ctx As RewriteContext)
            If forms Is Nothing Then Return
            For Each form In forms
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then
                    Dim fnCtx As New RewriteContext With {
                        .FileName = ctx.FileName,
                        .SourceText = ctx.SourceText,
                        .MemberName = defn.Name
                    }
                    RewriteObject(defn.Body, fnCtx)
                    Continue For
                End If
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then
                    RewriteForms(modDecl.Forms, ctx)
                    Continue For
                End If
                Dim topCtx As New RewriteContext With {
                    .FileName = ctx.FileName,
                    .SourceText = ctx.SourceText,
                    .MemberName = "<top-level>"
                }
                RewriteObject(form, topCtx)
            Next
        End Sub

        Private Sub CollectDefinitions(forms As IEnumerable(Of AstNode), fileName As String)
            If forms Is Nothing Then Return
            For Each form In forms
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then
                    CollectFunction(defn, fileName)
                    Continue For
                End If
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then CollectDefinitions(modDecl.Forms, fileName)
            Next
        End Sub

        Private Sub ReportP0110(ann As AnnotationNode, fileName As String, message As String)
            _diagnostics.AddError(DiagnosticCodes.InvalidAnnotationTarget, ann.Span, message,
                                  "use [@conditional ""DEBUG""] only on a defn returning Unit, and caller-info annotations only on trailing Str/Int parameters")
        End Sub

        Private Sub CollectFunction(defn As DefnDeclaration, fileName As String)
            Dim info As New FunctionInfo With {.TotalParamCount = defn.Parameters.Count}
            For Each p In defn.Parameters
                info.ParamNames.Add(p.Name)
            Next

            For Each ann In defn.Annotations
                If String.Equals(ann.Name, "conditional", StringComparison.Ordinal) Then
                    Dim symbol As String = Nothing
                    If ann.Arguments.Count = 0 Then
                        symbol = "DEBUG"
                    ElseIf TypeOf ann.Arguments(0) Is String Then
                        symbol = DirectCast(ann.Arguments(0), String)
                    End If
                    If String.IsNullOrEmpty(symbol) Then
                        ReportP0110(ann, fileName, "[@conditional] requires a compilation symbol string, e.g. [@conditional ""DEBUG""]")
                        Continue For
                    End If
                    Dim named = TryCast(defn.ReturnType, NamedTypeNode)
                    If named Is Nothing OrElse Not String.Equals(named.Name, "Unit", StringComparison.Ordinal) Then
                        ReportP0110(ann, fileName,
                                    "[@conditional] requires the annotated defn to return Unit (matching .NET Conditional on Sub), found " &
                                    If(defn.ReturnType Is Nothing, "<none>", defn.ReturnType.GetType().Name))
                        Continue For
                    End If
                    info.ConditionalSymbol = symbol
                End If
            Next

            Dim trailingStart = defn.Parameters.Count
            While trailingStart > 0
                Dim p = defn.Parameters(trailingStart - 1)
                If Not HasAnyCallerAnnotation(p) Then Exit While
                trailingStart -= 1
            End While

            For i As Integer = 0 To defn.Parameters.Count - 1
                Dim p = defn.Parameters(i)
                Dim callerAnns As New List(Of AnnotationNode)()
                For Each ann In p.Annotations
                    If CallerNames.Contains(ann.Name) Then callerAnns.Add(ann)
                Next
                If callerAnns.Count = 0 Then Continue For
                If i < trailingStart Then
                    ReportP0110(callerAnns(0), fileName, "caller-info annotations must be on trailing parameters only")
                    Continue For
                End If
                If callerAnns.Count <> 1 Then
                    ReportP0110(callerAnns(1), fileName, "a parameter may carry only one caller-info annotation")
                    Continue For
                End If
                Dim ann0 = callerAnns(0)
                Dim expectedType = If(String.Equals(ann0.Name, "caller_line", StringComparison.Ordinal), "Int", "Str")
                Dim namedType = TryCast(p.TypeAnnotation, NamedTypeNode)
                If namedType Is Nothing OrElse Not String.Equals(namedType.Name, expectedType, StringComparison.Ordinal) Then
                    ReportP0110(ann0, fileName, "[@" & ann0.Name & "] requires a " & expectedType & " parameter")
                    Continue For
                End If
                Dim cpi As New CallerParamInfo With {.Index = i, .Kind = ann0.Name}
                If String.Equals(ann0.Name, "caller_arg", StringComparison.Ordinal) Then
                    Dim sourceName As String = Nothing
                    If ann0.Arguments.Count > 0 AndAlso TypeOf ann0.Arguments(0) Is String Then
                        sourceName = DirectCast(ann0.Arguments(0), String)
                    End If
                    Dim sourceIndex = info.ParamNames.IndexOf(If(sourceName, String.Empty))
                    If sourceIndex < 0 OrElse sourceIndex >= i Then
                        ReportP0110(ann0, fileName, "[@caller_arg] must name an earlier parameter of the same defn")
                        Continue For
                    End If
                    cpi.SourceParam = sourceName
                End If
                info.CallerParams.Add(cpi)
            Next

            info.CallerParams.Sort(Function(a, b) a.Index.CompareTo(b.Index))
            info.RequiredParamCount = trailingStart
            _functions(defn.Name) = info
        End Sub

        Private Shared Function HasAnyCallerAnnotation(p As ParameterNode) As Boolean
            For Each ann In p.Annotations
                If CallerNames.Contains(ann.Name) Then Return True
            Next
            Return False
        End Function

        Private Function RewriteExpr(expr As ExprNode, ctx As RewriteContext) As ExprNode
            If expr Is Nothing Then Return Nothing
            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr Is Nothing Then
                RewriteObject(expr, ctx)
                Return expr
            End If

            Dim calleeName As String = Nothing
            Dim nameExpr = TryCast(callExpr.Callee, NameExprNode)
            If nameExpr IsNot Nothing Then
                If nameExpr.Kind = IdentifierKind.Qualified Then
                    calleeName = nameExpr.MemberName
                Else
                    calleeName = nameExpr.Text
                End If
            End If

            Dim info As FunctionInfo = Nothing
            If calleeName IsNot Nothing AndAlso _functions.TryGetValue(calleeName, info) Then
                If info.ConditionalSymbol IsNot Nothing AndAlso Not _defines.Contains(info.ConditionalSymbol) Then
                    ' Conditional("DEBUG") semantics: remove the entire call site including argument evaluation.
                    Return New UnitLiteralExprNode("()", callExpr.Span)
                End If
            End If

            Dim explicitArgs As New List(Of ExprNode)(callExpr.Arguments)
            For i As Integer = 0 To callExpr.Arguments.Count - 1
                callExpr.Arguments(i) = RewriteExpr(callExpr.Arguments(i), ctx)
            Next
            RewriteObject(callExpr.Callee, ctx)

            If info IsNot Nothing AndAlso info.CallerParams.Count > 0 AndAlso
               callExpr.Arguments.Count >= info.RequiredParamCount AndAlso
               callExpr.Arguments.Count < info.TotalParamCount Then
                For Each cpi In info.CallerParams
                    If cpi.Index < callExpr.Arguments.Count Then Continue For
                    callExpr.Arguments.Add(MakeCallerLiteral(cpi, callExpr, explicitArgs, info, ctx))
                Next
            End If
            Return callExpr
        End Function

        Private Function MakeCallerLiteral(cpi As CallerParamInfo, callExpr As CallExprNode,
                                           explicitArgs As List(Of ExprNode), info As FunctionInfo,
                                           ctx As RewriteContext) As ExprNode
            Dim span As SourceSpan = callExpr.Span
            Select Case cpi.Kind
                Case "caller_file"
                    Dim fileText = If(String.IsNullOrEmpty(ctx.FileName), "<unknown>", ctx.FileName)
                    Return New StringLiteralExprNode(fileText, AnnotationCollector.JsonQuote(fileText), span)
                Case "caller_line"
                    Dim lineNum = If(span.Start.Line > 0, span.Start.Line, -1)
                    Dim raw = lineNum.ToString(CultureInfo.InvariantCulture)
                    Return New IntegerLiteralExprNode(New BigInteger(lineNum), String.Empty, raw, span)
                Case "caller_member"
                    Dim memberText = If(String.IsNullOrEmpty(ctx.MemberName), "<unknown>", ctx.MemberName)
                    Return New StringLiteralExprNode(memberText, AnnotationCollector.JsonQuote(memberText), span)
                Case Else ' caller_arg
                    Dim sourceIndex = info.ParamNames.IndexOf(cpi.SourceParam)
                    Dim exprText As String = Nothing
                    If sourceIndex >= 0 AndAlso sourceIndex < explicitArgs.Count Then
                        Dim argSpan = explicitArgs(sourceIndex).Span
                        If Not String.IsNullOrEmpty(ctx.SourceText) AndAlso argSpan.Start.Offset >= 0 AndAlso
                           argSpan.EndPosition.Offset <= ctx.SourceText.Length AndAlso
                           argSpan.EndPosition.Offset >= argSpan.Start.Offset Then
                            exprText = ctx.SourceText.Substring(argSpan.Start.Offset, argSpan.EndPosition.Offset - argSpan.Start.Offset)
                        End If
                    End If
                    If String.IsNullOrWhiteSpace(exprText) Then exprText = "<unknown>"
                    Return New StringLiteralExprNode(exprText, AnnotationCollector.JsonQuote(exprText), span)
            End Select
        End Function

        Private Sub RewriteObject(value As Object, ctx As RewriteContext)
            If value Is Nothing Then Return
            Dim node = TryCast(value, AstNode)
            If node IsNot Nothing Then
                Dim props = node.GetType().GetProperties(BindingFlags.Public Or BindingFlags.Instance)
                For Each p In props
                    If p.GetIndexParameters().Length <> 0 OrElse Not p.CanRead Then Continue For
                    If String.Equals(p.Name, "Annotations", StringComparison.Ordinal) Then Continue For
                    Dim child As Object = Nothing
                    Try
                        child = p.GetValue(node, Nothing)
                    Catch
                        Continue For
                    End Try
                    Dim childExpr = TryCast(child, ExprNode)
                    If childExpr IsNot Nothing Then
                        Dim rewritten = RewriteExpr(childExpr, ctx)
                        If p.CanWrite Then p.SetValue(node, rewritten, Nothing)
                    ElseIf TypeOf child Is AstNode OrElse TypeOf child Is IList Then
                        RewriteObject(child, ctx)
                    End If
                Next
                Return
            End If

            Dim list = TryCast(value, IList)
            If list IsNot Nothing Then
                For i As Integer = 0 To list.Count - 1
                    Dim item = list(i)
                    Dim itemExpr = TryCast(item, ExprNode)
                    If itemExpr IsNot Nothing Then
                        list(i) = RewriteExpr(itemExpr, ctx)
                    Else
                        RewriteObject(item, ctx)
                    End If
                Next
            End If
        End Sub
    End Class

End Namespace