Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports System.Globalization
Imports System.Numerics
Imports System.Reflection
Imports System.Text
Imports Axiom.Syntax

Namespace CodeGen

    ''' <summary>A single [@name ...] annotation discovered on a symbol object.</summary>
    Public NotInheritable Class AnnotationRecord
        Public Property Name As String = String.Empty
        Public Property TargetKind As String = String.Empty
        Public Property TargetName As String = String.Empty
        Public Property ParentName As String = String.Empty
        Public Property Arguments As List(Of Object) = New List(Of Object)()
        Public Property SourceFile As String = String.Empty
        Public Property Line As Integer = -1
        Public Property Column As Integer = -1
        Public Property ExpressionText As String = String.Empty
        Public Property ParamCount As Integer = -1
        Public Property ReturnType As String = String.Empty
    End Class

    ''' <summary>
    ''' Collects annotations from parsed AXIOM programs into a deterministic, JSON-serializable
    ''' symbol manifest. This replaces .NET reflection for AXIOM's DebugAudit test discovery.
    ''' </summary>
    Public NotInheritable Class AnnotationCollector

        Public Shared Function Collect(parsedUnits As IEnumerable(Of KeyValuePair(Of String, ProgramNode))) As List(Of AnnotationRecord)
            Dim records As New List(Of AnnotationRecord)()
            If parsedUnits Is Nothing Then Return records
            For Each unit In parsedUnits
                If unit.Value Is Nothing Then Continue For
                Dim sourceText = If(unit.Value.SourceText, String.Empty)
                Dim fileName = If(unit.Key, "<memory>")
                CollectForms(unit.Value.Forms, fileName, sourceText, String.Empty, records)
            Next
            Return records
        End Function

        Public Shared Function ManifestJson(records As IEnumerable(Of AnnotationRecord)) As String
            Dim list = If(records Is Nothing, New List(Of AnnotationRecord)(), New List(Of AnnotationRecord)(records))
            Dim sb As New StringBuilder()
            sb.Append("{""ok"":true,""count"":").Append(list.Count.ToString(CultureInfo.InvariantCulture)).Append(",""annotations"":[")
            For i As Integer = 0 To list.Count - 1
                If i > 0 Then sb.Append(",")
                Dim r = list(i)
                sb.Append("{""name"":").Append(JsonQuote(r.Name))
                sb.Append(",""targetKind"":").Append(JsonQuote(r.TargetKind))
                sb.Append(",""targetName"":").Append(JsonQuote(r.TargetName))
                sb.Append(",""parentName"":").Append(JsonQuote(r.ParentName))
                sb.Append(",""arguments"":").Append(ArgumentJson(r.Arguments))
                sb.Append(",""sourceFile"":").Append(JsonQuote(r.SourceFile))
                sb.Append(",""line"":").Append(r.Line.ToString(CultureInfo.InvariantCulture))
                sb.Append(",""column"":").Append(r.Column.ToString(CultureInfo.InvariantCulture))
                sb.Append(",""expression"":").Append(JsonQuote(r.ExpressionText))
                If r.ParamCount >= 0 Then sb.Append(",""paramCount"":").Append(r.ParamCount.ToString(CultureInfo.InvariantCulture))
                If Not String.IsNullOrEmpty(r.ReturnType) Then sb.Append(",""returnType"":").Append(JsonQuote(r.ReturnType))
                sb.Append("}")
            Next
            sb.Append("]}")
            Return sb.ToString()
        End Function

        Friend Shared Function JsonQuote(value As String) As String
            If value Is Nothing Then Return "null"
            Dim sb As New StringBuilder(value.Length + 2)
            sb.Append(""""c)
            For Each ch In value
                Select Case ch
                    Case """"c
                        sb.Append("\""")
                    Case "\"c
                        sb.Append("\\")
                    Case ChrW(8)
                        sb.Append("\b")
                    Case ChrW(12)
                        sb.Append("\f")
                    Case ChrW(10)
                        sb.Append("\n")
                    Case ChrW(13)
                        sb.Append("\r")
                    Case ChrW(9)
                        sb.Append("\t")
                    Case Else
                        If AscW(ch) < 32 Then
                            sb.Append("\u").Append(AscW(ch).ToString("x4", CultureInfo.InvariantCulture))
                        Else
                            sb.Append(ch)
                        End If
                End Select
            Next
            sb.Append(""""c)
            Return sb.ToString()
        End Function

        Private Shared Function ArgumentJson(args As IEnumerable(Of Object)) As String
            Dim sb As New StringBuilder()
            sb.Append("[")
            If args IsNot Nothing Then
                Dim first As Boolean = True
                For Each item In args
                    If Not first Then sb.Append(",")
                    first = False
                    sb.Append(ValueJson(item))
                Next
            End If
            sb.Append("]")
            Return sb.ToString()
        End Function

        Private Shared Function ValueJson(value As Object) As String
            If value Is Nothing Then Return "null"
            If TypeOf value Is String Then Return JsonQuote(DirectCast(value, String))
            If TypeOf value Is Boolean Then Return If(DirectCast(value, Boolean), "true", "false")
            If TypeOf value Is BigInteger Then Return DirectCast(value, BigInteger).ToString(CultureInfo.InvariantCulture)
            If TypeOf value Is Double Then
                Dim d = DirectCast(value, Double)
                If Double.IsNaN(d) OrElse Double.IsInfinity(d) Then Return JsonQuote(d.ToString(CultureInfo.InvariantCulture))
                Return d.ToString("R", CultureInfo.InvariantCulture)
            End If
            If TypeOf value Is Integer OrElse TypeOf value Is Long OrElse TypeOf value Is Short Then
                Return Convert.ToString(value, CultureInfo.InvariantCulture)
            End If
            Dim seq = TryCast(value, IEnumerable)
            If seq IsNot Nothing Then Return ArgumentJson(CastObjects(seq))
            Return JsonQuote(value.ToString())
        End Function

        Private Shared Iterator Function CastObjects(seq As IEnumerable) As IEnumerable(Of Object)
            For Each item In seq
                Yield item
            Next
        End Function

        Private Shared Sub CollectForms(forms As IEnumerable(Of AstNode), fileName As String, sourceText As String,
                                        parentName As String, records As List(Of AnnotationRecord))
            If forms Is Nothing Then Return
            For Each form In forms
                CollectNode(form, fileName, sourceText, parentName, records)
            Next
        End Sub

        Private Shared Sub AddRecords(node As AstNode, targetKind As String, targetName As String,
                                      parentName As String, fileName As String, sourceText As String,
                                      records As List(Of AnnotationRecord),
                                      Optional paramCount As Integer = -1,
                                      Optional returnType As String = "")
            If node Is Nothing Then Return
            For Each ann In node.Annotations
                Dim exprText As String = String.Empty
                If Not String.IsNullOrEmpty(sourceText) AndAlso ann.Span.Start.Offset >= 0 AndAlso
                   ann.Span.EndPosition.Offset <= sourceText.Length AndAlso ann.Span.EndPosition.Offset >= ann.Span.Start.Offset Then
                    exprText = sourceText.Substring(ann.Span.Start.Offset, ann.Span.EndPosition.Offset - ann.Span.Start.Offset)
                End If
                records.Add(New AnnotationRecord With {
                    .Name = ann.Name,
                    .TargetKind = targetKind,
                    .TargetName = If(targetName, String.Empty),
                    .ParentName = If(parentName, String.Empty),
                    .Arguments = If(ann.Arguments, New List(Of Object)()),
                    .SourceFile = If(fileName, "<memory>"),
                    .Line = ann.Span.Start.Line,
                    .Column = ann.Span.Start.Column,
                    .ExpressionText = exprText,
                    .ParamCount = paramCount,
                    .ReturnType = If(returnType, String.Empty)
                })
            Next
        End Sub

        Private Shared Sub CollectNode(node As AstNode, fileName As String, sourceText As String,
                                       parentName As String, records As List(Of AnnotationRecord))
            If node Is Nothing Then Return

            Dim defn = TryCast(node, DefnDeclaration)
            If defn IsNot Nothing Then
                Dim retDesc = If(defn.ReturnType Is Nothing, String.Empty, defn.ReturnType.GetType().Name)
                Dim namedRet = TryCast(defn.ReturnType, NamedTypeNode)
                If namedRet IsNot Nothing Then retDesc = namedRet.Name
                AddRecords(defn, "function", defn.Name, parentName, fileName, sourceText, records,
                           defn.Parameters.Count, retDesc)
                For Each p In defn.Parameters
                    AddRecords(p, "parameter", p.Name, defn.Name, fileName, sourceText, records)
                Next
                CollectExprs(defn.Body, fileName, sourceText, defn.Name, records)
                Return
            End If

            Dim defDecl = TryCast(node, DefDeclaration)
            If defDecl IsNot Nothing Then
                AddRecords(defDecl, "moduleVariable", defDecl.Name, parentName, fileName, sourceText, records)
                If defDecl.Value IsNot Nothing Then CollectNode(defDecl.Value, fileName, sourceText, parentName, records)
                Return
            End If

            Dim dataDecl = TryCast(node, DataDeclaration)
            If dataDecl IsNot Nothing Then
                AddRecords(dataDecl, "type", dataDecl.Name, parentName, fileName, sourceText, records)
                For Each ctor In dataDecl.Constructors
                    AddRecords(ctor, "constructor", ctor.Name, dataDecl.Name, fileName, sourceText, records)
                    For Each field In ctor.Fields
                        AddRecords(field, "field", If(field.Name, String.Empty), ctor.Name, fileName, sourceText, records)
                    Next
                Next
                Return
            End If

            Dim moduleDecl = TryCast(node, ModuleDeclaration)
            If moduleDecl IsNot Nothing Then
                AddRecords(moduleDecl, "module", moduleDecl.Name, parentName, fileName, sourceText, records)
                CollectForms(moduleDecl.Forms, fileName, sourceText, parentName, records)
                Return
            End If

            Dim useDecl = TryCast(node, UseDeclaration)
            If useDecl IsNot Nothing Then
                AddRecords(useDecl, "use", useDecl.ModuleName, parentName, fileName, sourceText, records)
                Return
            End If

            If TypeOf node Is ExprNode Then
                CollectNode(DirectCast(node, ExprNode), fileName, sourceText, parentName, records)
            End If
        End Sub

        Private Shared Sub CollectExprs(exprs As IEnumerable(Of ExprNode), fileName As String, sourceText As String,
                                        parentName As String, records As List(Of AnnotationRecord))
            If exprs Is Nothing Then Return
            For Each expr In exprs
                If expr IsNot Nothing Then CollectNode(CType(expr, AstNode), fileName, sourceText, parentName, records)
            Next
        End Sub

        Private Shared Sub CollectNode(expr As ExprNode, fileName As String, sourceText As String,
                                       parentName As String, records As List(Of AnnotationRecord))
            AddRecords(expr, "expression", String.Empty, parentName, fileName, sourceText, records)

            Dim letExpr = TryCast(expr, LetExprNode)
            If letExpr IsNot Nothing Then
                CollectBindings(letExpr.Bindings, fileName, sourceText, parentName, records)
            End If
            Dim loopExpr = TryCast(expr, LoopExprNode)
            If loopExpr IsNot Nothing Then
                CollectBindings(loopExpr.Bindings, fileName, sourceText, parentName, records)
            End If
            Dim fnExpr = TryCast(expr, FnExprNode)
            If fnExpr IsNot Nothing Then
                For Each p In fnExpr.Parameters
                    AddRecords(p, "parameter", p.Name, parentName, fileName, sourceText, records)
                Next
            End If

            AstTraversal.ForEachChildExpr(expr,
                Sub(child) CollectNode(child, fileName, sourceText, parentName, records))
        End Sub

        Private Shared Sub CollectBindings(bindings As IEnumerable(Of BindingNode), fileName As String,
                                           sourceText As String, parentName As String,
                                           records As List(Of AnnotationRecord))
            If bindings Is Nothing Then Return
            For Each b In bindings
                AddRecords(b, "localVariable", b.Name, parentName, fileName, sourceText, records)
                If b.Value IsNot Nothing Then CollectNode(b.Value, fileName, sourceText, parentName, records)
            Next
        End Sub
    End Class

    Friend Module AstTraversal
        Private ReadOnly ChildProperties As New Dictionary(Of Type, List(Of PropertyInfo))()

        Public Sub ForEachChildExpr(node As AstNode, action As Action(Of ExprNode))
            If node Is Nothing OrElse action Is Nothing Then Return
            Dim props = GetChildProperties(node.GetType())
            For Each prop In props
                Dim value As Object = Nothing
                Try
                    value = prop.GetValue(node, Nothing)
                Catch
                    Continue For
                End Try
                VisitValue(value, action)
            Next
        End Sub

        Private Sub VisitValue(value As Object, action As Action(Of ExprNode))
            If value Is Nothing Then Return
            Dim expr = TryCast(value, ExprNode)
            If expr IsNot Nothing Then
                action(expr)
                Return
            End If
            If TypeOf value Is AstNode Then
                ForEachChildExpr(DirectCast(value, AstNode), action)
                Return
            End If
            Dim list = TryCast(value, IList)
            If list IsNot Nothing Then
                For Each item In list
                    VisitValue(item, action)
                Next
            End If
        End Sub

        Private Function GetChildProperties(type As Type) As List(Of PropertyInfo)
            Dim cached As List(Of PropertyInfo) = Nothing
            If ChildProperties.TryGetValue(type, cached) Then Return cached
            cached = New List(Of PropertyInfo)()
            For Each p In type.GetProperties(BindingFlags.Public Or BindingFlags.Instance)
                If p.GetIndexParameters().Length <> 0 OrElse Not p.CanRead Then Continue For
                If String.Equals(p.Name, "Span", StringComparison.Ordinal) Then Continue For
                Dim pt = p.PropertyType
                If GetType(ExprNode).IsAssignableFrom(pt) OrElse GetType(AstNode).IsAssignableFrom(pt) OrElse
                   GetType(IList).IsAssignableFrom(pt) Then
                    cached.Add(p)
                End If
            Next
            ChildProperties(type) = cached
            Return cached
        End Function
    End Module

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
