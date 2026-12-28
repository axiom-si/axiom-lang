Imports System.Globalization
Imports System.Numerics
Imports System.Text
Imports Axiom.Syntax

Namespace CodeGen.Annotations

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

End Namespace