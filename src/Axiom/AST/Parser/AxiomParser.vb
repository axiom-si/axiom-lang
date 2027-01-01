Imports Axiom.Diagnostics

Namespace Syntax


    ''' <summary>Reduces S-expressions into a typed AST following the AXIOM grammar.</summary>
    Public NotInheritable Class AxiomParser
        Private ReadOnly _data As List(Of SExpr)
        Private ReadOnly _diagnostics As DiagnosticBag

        Private Sub New(data As List(Of SExpr), diagnostics As DiagnosticBag)
            Me._data = data
            Me._diagnostics = diagnostics
        End Sub

        Public Shared Function Parse(source As String, Optional fileName As String = "<memory>") As ParseResult
            Dim bag As New DiagnosticBag(fileName)
            Dim lexer As New AxiomLexer(source, fileName, bag)
            Dim tokens = lexer.Tokenize()
            Dim reader As New SExpressionReader(tokens, bag)
            Dim data = reader.ReadAll()
            Dim parser As New AxiomParser(data, bag)
            Dim forms = parser.ParseProgramForms()

            Dim programSpan As SourceSpan
            If forms.Count = 0 Then
                Dim pos As New SourcePosition(1, 1, 0)
                programSpan = New SourceSpan(pos, pos)
            Else
                programSpan = New SourceSpan(forms(0).Span.Start, forms(forms.Count - 1).Span.EndPosition)
            End If

            Dim program As New ProgramNode(forms, programSpan) With {
                .SourceText = If(source, String.Empty)
            }
            Return New ParseResult(program, bag.Items, tokens)
        End Function

        Private Function ParseProgramForms() As List(Of AstNode)
            Dim forms As New List(Of AstNode)()
            ParseAnnotatedForms(_data, forms)
            Return forms
        End Function

        ''' <summary>Parses a sequence of forms, attaching leading [@name ...] annotations to the next symbol.</summary>
        Private Sub ParseAnnotatedForms(items As List(Of SExpr), target As List(Of AstNode))
            Dim pending As New List(Of AnnotationNode)()
            For Each item In items
                If IsAnnotationForm(item) Then
                    pending.Add(ParseAnnotation(DirectCast(item, SVector)))
                    Continue For
                End If
                Dim node = ParseTopForm(item)
                If pending.Count > 0 Then
                    node.AttachAnnotations(pending)
                    pending.Clear()
                End If
                target.Add(node)
            Next
            If pending.Count > 0 Then
                Report(DiagnosticCodes.InvalidAnnotationPlacement, pending(0).Span,
                       "annotation has no target symbol",
                       "place [@name ...] immediately before a defn, def, data, module or use form")
            End If
        End Sub

        ' -----------------------------------------------------------------
        ' Top-level definitions
        ' -----------------------------------------------------------------

        Private Function ParseTopForm(node As SExpr) As AstNode
            Dim list = TryCast(node, SList)
            If list IsNot Nothing AndAlso list.Items.Count > 0 Then
                Dim head = AtomToken(list.Items(0))
                If head IsNot Nothing AndAlso head.Kind = TokenKind.ValueIdentifier AndAlso String.Equals(head.Text, "record", StringComparison.Ordinal) Then
                    ' `record` is a contextual top-level keyword so existing identifiers named `record` keep working.
                    Return ParseRecord(list)
                End If
                If head IsNot Nothing AndAlso head.Kind = TokenKind.Keyword Then
                    Select Case head.Text
                        Case "defn"
                            Return ParseDefn(list)
                        Case "def"
                            Return ParseDef(list)
                        Case "data"
                            Return ParseData(list)
                        Case "record"
                            Return ParseRecord(list)
                        Case "use"
                            Return ParseUse(list)
                        Case "module"
                            Return ParseModuleDeclaration(list)
                    End Select
                End If
            End If
            Return ParseExpr(node)
        End Function

        Private Function ParseDefn(list As SList) As AstNode
            Dim items = list.Items
            If items.Count < 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "defn requires a function name", "example: (defn f (x Int) -> Int x)")
                Return New ErrorExprNode("malformed defn", list.Span)
            End If

            Dim nameTok = TryValueIdentifier(items(1))
            If nameTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, items(1).Span, "defn name must be a lowercase value identifier", "example: (defn solve (n Int) -> Int ...)")
                Return New ErrorExprNode("invalid defn name", list.Span)
            End If

            Dim parameters As New List(Of ParameterNode)()
            Dim pendingParams As New List(Of AnnotationNode)()
            Dim i As Integer = 2
            While i < items.Count AndAlso Not IsKeywordNode(items(i), "->")
                If IsAnnotationForm(items(i)) Then
                    pendingParams.Add(ParseAnnotation(DirectCast(items(i), SVector)))
                Else
                    Dim p = ParseDefnParameter(items(i))
                    If p IsNot Nothing Then
                        If pendingParams.Count > 0 Then
                            p.AttachAnnotations(pendingParams)
                            pendingParams.Clear()
                        End If
                        parameters.Add(p)
                    End If
                End If
                i += 1
            End While
            If pendingParams.Count > 0 Then
                Report(DiagnosticCodes.InvalidAnnotationPlacement, pendingParams(0).Span,
                       "annotation has no parameter target",
                       "place [@name ...] immediately before a (name Type) parameter")
            End If

            If i >= items.Count OrElse Not IsKeywordNode(items(i), "->") Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "defn requires '->' after the parameter list", "template: (defn name (p T) -> R body...)")
                Return New ErrorExprNode("missing -> in defn", list.Span)
            End If
            i += 1

            If i >= items.Count Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "defn requires a return type after '->'", "template: (defn name (p T) -> R body...)")
                Return New ErrorExprNode("missing defn return type", list.Span)
            End If

            Dim returnType = ParseType(items(i))
            i += 1

            If i >= items.Count Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "defn requires at least one body expression", "template: (defn name (p T) -> R body...)")
                Return New ErrorExprNode("missing defn body", list.Span)
            End If

            Dim body As New List(Of ExprNode)()
            While i < items.Count
                body.Add(ParseExpr(items(i)))
                i += 1
            End While

            Return New DefnDeclaration(nameTok.Text, parameters, returnType, body, list.Span)
        End Function

        Private Function ParseDefnParameter(node As SExpr) As ParameterNode
            Dim list = TryCast(node, SList)
            If list Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, node.Span, "defn parameter must be written (name Type)", "example: (n Int)")
                Return Nothing
            End If
            Dim pending As New List(Of AnnotationNode)()
            Dim idx As Integer = 0
            While idx < list.Items.Count AndAlso IsAnnotationForm(list.Items(idx))
                pending.Add(ParseAnnotation(DirectCast(list.Items(idx), SVector)))
                idx += 1
            End While
            If list.Items.Count - idx <> 2 Then
                Report(DiagnosticCodes.MalformedForm, node.Span, "defn parameter must be written (name Type) with optional [@name ...] annotations", "example: (n Int) or ([@caller_line] line Int)")
                Return Nothing
            End If
            Dim nameTok = TryValueIdentifier(list.Items(idx))
            If nameTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Items(idx).Span, "parameter name must be a lowercase value identifier", "example: (n Int)")
                Return Nothing
            End If
            Dim typeNode = ParseType(list.Items(idx + 1))
            Dim result As New ParameterNode(nameTok.Text, typeNode, list.Span)
            If pending.Count > 0 Then result.AttachAnnotations(pending)
            Return result
        End Function

        Private Function ParseDef(list As SList) As AstNode
            Dim items = list.Items
            If items.Count <> 4 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "def must be written (def name Type value)", "example: (def limit Int 1000000)")
                Return New ErrorExprNode("malformed def", list.Span)
            End If
            Dim nameTok = TryValueIdentifier(items(1))
            If nameTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, items(1).Span, "def name must be a lowercase value identifier", "example: (def limit Int 1000000)")
                Return New ErrorExprNode("invalid def name", list.Span)
            End If
            Dim typeNode = ParseType(items(2))
            Dim value = ParseExpr(items(3))
            Return New DefDeclaration(nameTok.Text, typeNode, value, list.Span)
        End Function

        Private Function ParseData(list As SList) As AstNode
            Dim items = list.Items
            If items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "data must be written (data TypeName (typeParams...) constructors...)", "example: (data Expr () (Num (val Int)) (Neg Expr))")
                Return New ErrorExprNode("malformed data", list.Span)
            End If

            Dim nameAtom = TryCast(items(1), SAtom)
            If nameAtom Is Nothing OrElse nameAtom.Token.Kind <> TokenKind.TypeIdentifier Then
                Report(DiagnosticCodes.MalformedForm, items(1).Span, "data type name must start with an uppercase letter", "example: (data Expr () ...)")
                Return New ErrorExprNode("invalid data name", list.Span)
            End If

            Dim paramList = TryCast(items(2), SList)
            If paramList Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, items(2).Span, "data requires a parenthesized type parameter list, even when empty", "write () when the type has no parameters: (data Expr () ...)")
                Return New ErrorExprNode("missing data type parameter list", list.Span)
            End If

            Dim typeParams As New List(Of String)()
            For Each p In paramList.Items
                Dim pt = TryValueIdentifier(p)
                If pt Is Nothing Then
                    Report(DiagnosticCodes.MalformedForm, p.Span, "data type parameter must be a lowercase identifier", "example: (data Option (t) ...)")
                Else
                    typeParams.Add(pt.Text)
                End If
            Next

            Dim constructors As New List(Of ConstructorDeclaration)()
            Dim pendingCtors As New List(Of AnnotationNode)()
            For i As Integer = 3 To items.Count - 1
                If IsAnnotationForm(items(i)) Then
                    pendingCtors.Add(ParseAnnotation(DirectCast(items(i), SVector)))
                    Continue For
                End If
                Dim ctor = ParseConstructorDeclaration(items(i))
                If ctor IsNot Nothing Then
                    If pendingCtors.Count > 0 Then
                        ctor.AttachAnnotations(pendingCtors)
                        pendingCtors.Clear()
                    End If
                    constructors.Add(ctor)
                End If
            Next
            If pendingCtors.Count > 0 Then
                Report(DiagnosticCodes.InvalidAnnotationPlacement, pendingCtors(0).Span,
                       "annotation has no constructor target",
                       "place [@name ...] immediately before a data constructor")
            End If

            Return New DataDeclaration(nameAtom.Token.Text, typeParams, constructors, list.Span)
        End Function

        Private Function ParseRecord(list As SList) As AstNode
            Dim items = list.Items
            If items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "record must be written (record TypeName (typeParams...) (field Type) ...)", "example: (record Point () (x F64) (y F64))")
                Return New ErrorExprNode("malformed record", list.Span)
            End If

            Dim nameAtom = TryCast(items(1), SAtom)
            If nameAtom Is Nothing OrElse nameAtom.Token.Kind <> TokenKind.TypeIdentifier Then
                Report(DiagnosticCodes.MalformedForm, items(1).Span, "record type name must start with an uppercase letter", "example: (record Point () (x F64) (y F64))")
                Return New ErrorExprNode("invalid record name", list.Span)
            End If

            Dim paramList = TryCast(items(2), SList)
            If paramList Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, items(2).Span, "record requires a parenthesized type parameter list, even when empty", "write () when the type has no parameters: (record Point () (x F64) (y F64))")
                Return New ErrorExprNode("missing record type parameter list", list.Span)
            End If

            Dim typeParams As New List(Of String)()
            For Each p In paramList.Items
                Dim pt = TryValueIdentifier(p)
                If pt Is Nothing Then
                    Report(DiagnosticCodes.MalformedForm, p.Span, "record type parameter must be a lowercase identifier", "example: (record Box (t) (value t))")
                Else
                    typeParams.Add(pt.Text)
                End If
            Next

            Dim fields As New List(Of FieldDeclaration)()
            Dim pendingFields As New List(Of AnnotationNode)()
            Dim seen As New HashSet(Of String)(StringComparer.Ordinal)
            For i As Integer = 3 To items.Count - 1
                If IsAnnotationForm(items(i)) Then
                    pendingFields.Add(ParseAnnotation(DirectCast(items(i), SVector)))
                    Continue For
                End If
                Dim field = ParseRecordField(items(i))
                If field IsNot Nothing Then
                    If pendingFields.Count > 0 Then
                        field.AttachAnnotations(pendingFields)
                        pendingFields.Clear()
                    End If
                    If field.Name IsNot Nothing Then
                        If Not seen.Add(field.Name) Then
                            Report(DiagnosticCodes.MalformedForm, field.Span,
                                   String.Format("duplicate record field '{0}' in record '{1}'", field.Name, nameAtom.Token.Text),
                                   "field names must be unique within a record")
                        End If
                    End If
                    fields.Add(field)
                End If
            Next
            If pendingFields.Count > 0 Then
                Report(DiagnosticCodes.InvalidAnnotationPlacement, pendingFields(0).Span,
                       "annotation has no record field target",
                       "place [@name ...] immediately before a record field (name Type)")
            End If
            If fields.Count = 0 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "record must declare at least one named field", "example: (record Point () (x F64) (y F64))")
            End If

            Return New RecordDeclaration(nameAtom.Token.Text, typeParams, fields, list.Span)
        End Function

        Private Function ParseRecordField(node As SExpr) As FieldDeclaration
            Dim list = TryCast(node, SList)
            If list Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, node.Span, "record field must be written (fieldName Type)", "example: (x F64)")
                Return Nothing
            End If

            Dim pending As New List(Of AnnotationNode)()
            Dim idx As Integer = 0
            While idx < list.Items.Count AndAlso IsAnnotationForm(list.Items(idx))
                pending.Add(ParseAnnotation(DirectCast(list.Items(idx), SVector)))
                idx += 1
            End While

            If list.Items.Count - idx <> 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "record field must be written (fieldName Type)", "example: (x F64)")
                Return Nothing
            End If
            Dim nameTok = TryValueIdentifier(list.Items(idx))
            If nameTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Items(idx).Span, "record field name must be a lowercase value identifier", "example: (x F64)")
                Return Nothing
            End If
            Dim fieldType = ParseType(list.Items(idx + 1))
            Dim field As New FieldDeclaration(nameTok.Text, fieldType, list.Span)
            If pending.Count > 0 Then field.AttachAnnotations(pending)
            Return field
        End Function

        Private Function ParseConstructorDeclaration(node As SExpr) As ConstructorDeclaration
            Dim atom = TryCast(node, SAtom)
            If atom IsNot Nothing Then
                If atom.Token.Kind = TokenKind.TypeIdentifier Then
                    Return New ConstructorDeclaration(atom.Token.Text, New List(Of FieldDeclaration)(), atom.Span)
                End If
                Report(DiagnosticCodes.MalformedForm, atom.Span, "data constructor must start with an uppercase letter", "example: None or (Some t)")
                Return Nothing
            End If

            Dim list = TryCast(node, SList)
            If list Is Nothing OrElse list.Items.Count = 0 Then
                Report(DiagnosticCodes.MalformedForm, node.Span, "malformed data constructor", "example: (Some t) or (Num (val Int))")
                Return Nothing
            End If

            Dim headAtom = TryCast(list.Items(0), SAtom)
            If headAtom Is Nothing OrElse headAtom.Token.Kind <> TokenKind.TypeIdentifier Then
                Report(DiagnosticCodes.MalformedForm, list.Items(0).Span, "data constructor name must start with an uppercase letter", "example: (Some t)")
                Return Nothing
            End If

            Dim fields As New List(Of FieldDeclaration)()
            Dim pendingFields As New List(Of AnnotationNode)()
            For i As Integer = 1 To list.Items.Count - 1
                If IsAnnotationForm(list.Items(i)) Then
                    pendingFields.Add(ParseAnnotation(DirectCast(list.Items(i), SVector)))
                    Continue For
                End If
                Dim field = ParseFieldDeclaration(list.Items(i))
                If pendingFields.Count > 0 Then
                    field.AttachAnnotations(pendingFields)
                    pendingFields.Clear()
                End If
                fields.Add(field)
            Next
            If pendingFields.Count > 0 Then
                Report(DiagnosticCodes.InvalidAnnotationPlacement, pendingFields(0).Span,
                       "annotation has no field target",
                       "place [@name ...] immediately before a data field")
            End If
            Return New ConstructorDeclaration(headAtom.Token.Text, fields, list.Span)
        End Function

        Private Function ParseFieldDeclaration(node As SExpr) As FieldDeclaration
            Dim atom = TryCast(node, SAtom)
            If atom IsNot Nothing Then
                Return New FieldDeclaration(Nothing, ParseType(node), node.Span)
            End If

            Dim list = TryCast(node, SList)
            If list Is Nothing Then
                Report(DiagnosticCodes.InvalidType, node.Span, "data field must be a type or (fieldName Type)", "example: Expr or (val Int)")
                Return New FieldDeclaration(Nothing, New ErrorTypeNode("invalid field", node.Span), node.Span)
            End If

            If list.Items.Count >= 1 Then
                Dim firstAsName = TryValueIdentifier(list.Items(0))
                If firstAsName IsNot Nothing Then
                    If list.Items.Count <> 2 Then
                        Report(DiagnosticCodes.MalformedForm, list.Span, "named field must be written (fieldName Type)", "example: (val Int)")
                        Dim badType As TypeNode = New ErrorTypeNode("malformed named field", list.Span)
                        If list.Items.Count >= 2 Then badType = ParseType(list.Items(1))
                        Return New FieldDeclaration(firstAsName.Text, badType, list.Span)
                    End If
                    Return New FieldDeclaration(firstAsName.Text, ParseType(list.Items(1)), list.Span)
                End If
            End If

            ' Anonymous field: the whole list is a type, e.g. (Vec Int), (-> A B), or () for Unit.
            Return New FieldDeclaration(Nothing, ParseType(node), node.Span)
        End Function

        Private Function ParseUse(list As SList) As AstNode
            Dim items = list.Items
            If items.Count <> 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "use must be written (use module [names...]) or (use module *)", "examples: (use coll [vec at]) or (use algo *)")
                Return New ErrorExprNode("malformed use", list.Span)
            End If

            Dim moduleTok = TryValueIdentifier(items(1))
            If moduleTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, items(1).Span, "module name must be a lowercase value identifier", "example: (use coll [vec at])")
                Return New ErrorExprNode("invalid module name", list.Span)
            End If

            Dim spec = items(2)
            Dim vec = TryCast(spec, SVector)
            If vec IsNot Nothing Then
                Dim names As New List(Of String)()
                For Each item In vec.Items
                    Dim nameTok = TryValueIdentifier(item)
                    If nameTok Is Nothing Then
                        Report(DiagnosticCodes.MalformedForm, item.Span, "import list items must be lowercase value identifiers", "example: (use coll [vec at])")
                    Else
                        names.Add(nameTok.Text)
                    End If
                Next
                Return New UseDeclaration(moduleTok.Text, False, names, list.Span)
            End If

            If IsSymbolicAtom(spec, "*") Then
                Return New UseDeclaration(moduleTok.Text, True, New List(Of String)(), list.Span)
            End If

            Report(DiagnosticCodes.MalformedForm, spec.Span, "use requires [name ...] or *", "examples: (use coll [vec at]) or (use algo *)")
            Return New UseDeclaration(moduleTok.Text, False, New List(Of String)(), list.Span)
        End Function

        Private Function ParseModuleDeclaration(list As SList) As AstNode
            Dim items = list.Items
            If items.Count < 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "module must be written (module name forms...)", "example: (module demo (defn f -> Unit ()))")
                Return New ErrorExprNode("malformed module", list.Span)
            End If
            Dim nameTok = TryValueIdentifier(items(1))
            If nameTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, items(1).Span, "module name must be a lowercase value identifier", "example: (module demo ...)")
                Return New ErrorExprNode("invalid module name", list.Span)
            End If
            Dim forms As New List(Of AstNode)()
            Dim inner As New List(Of SExpr)()
            For i As Integer = 2 To items.Count - 1
                inner.Add(items(i))
            Next
            ParseAnnotatedForms(inner, forms)
            Return New ModuleDeclaration(nameTok.Text, forms, list.Span)
        End Function

        ' -----------------------------------------------------------------
        ' Expressions
        ' -----------------------------------------------------------------

        Private Function ParseExpr(node As SExpr) As ExprNode
            Dim atom = TryCast(node, SAtom)
            If atom IsNot Nothing Then Return ParseAtomExpr(atom)

            Dim vec = TryCast(node, SVector)
            If vec IsNot Nothing Then
                If IsAnnotationForm(vec) Then
                    Report(DiagnosticCodes.InvalidAnnotationPlacement, vec.Span,
                           "annotation is only valid immediately before a symbol declaration",
                           "place [@name ...] before defn, def, data, use, module, a parameter, a binding or a data field")
                    Return New ErrorExprNode("misplaced annotation", vec.Span)
                End If
                Return ParseVectorLiteral(vec)
            End If

            Dim map = TryCast(node, SMap)
            If map IsNot Nothing Then Return ParseMapLiteral(map)

            Dim setNode = TryCast(node, SSet)
            If setNode IsNot Nothing Then Return ParseSetLiteral(setNode)

            Dim list = TryCast(node, SList)
            If list Is Nothing Then
                Report(DiagnosticCodes.InvalidExpression, node.Span, "expected an expression", "expressions are literals, names, calls, special forms or collection literals")
                Return New ErrorExprNode("expected expression", node.Span)
            End If

            If list.Items.Count = 0 Then
                Return New UnitLiteralExprNode("()", list.Span)
            End If

            Dim headTok = AtomToken(list.Items(0))
            If headTok IsNot Nothing AndAlso headTok.Kind = TokenKind.Keyword Then
                Select Case headTok.Text
                    Case "if"
                        Return ParseIf(list)
                    Case "when"
                        Return ParseWhen(list)
                    Case "let"
                        Return ParseLet(list)
                    Case "fn"
                        Return ParseFn(list)
                    Case "loop"
                        Return ParseLoop(list)
                    Case "recur"
                        Return ParseRecur(list)
                    Case "for"
                        Return ParseFor(list)
                    Case "for_collect"
                        Return ParseForCollect(list)
                    Case "while"
                        Return ParseWhile(list)
                    Case "match"
                        Return ParseMatch(list)
                    Case "cond"
                        Return ParseCond(list)
                    Case "and"
                        Return ParseLogical(list, LogicalOperatorKind.LogicalAnd)
                    Case "or"
                        Return ParseLogical(list, LogicalOperatorKind.LogicalOr)
                    Case "set!"
                        Return ParseSet(list)
                    Case "at"
                        Return ParseAtExpr(list)
                    Case "do"
                        Return ParseDo(list)
                    Case "block"
                        Return ParseBlock(list)
                    Case "return_from"
                        Return ParseReturnFrom(list)
                    Case "trap"
                        Return ParseTrap(list)
                    Case "defn", "def", "data", "record", "use", "module"
                        Report(DiagnosticCodes.InvalidExpression, list.Span,
                               String.Format("definition form '{0}' is only allowed at top level", headTok.Text),
                               "move the definition out of the expression or use let/fn inside expressions")
                        Return New ErrorExprNode("definition in expression position", list.Span)
                    Case "else", "as", "guard", "->", "_"
                        Report(DiagnosticCodes.InvalidExpression, headTok.Span,
                               String.Format("keyword '{0}' cannot be used as an expression", headTok.Text),
                               "remove the keyword or use it in its valid syntactic position")
                        Return New ErrorExprNode("invalid keyword in expression", list.Span)
                End Select
            End If

            Dim callee = ParseExpr(list.Items(0))
            Dim args As New List(Of ExprNode)()
            Dim named As New List(Of NamedArgumentNode)()
            Dim i As Integer = 1
            While i < list.Items.Count
                Dim item = list.Items(i)
                Dim argTok = AtomToken(item)
                If argTok IsNot Nothing AndAlso argTok.Kind = TokenKind.KeywordArgument Then
                    If i + 1 >= list.Items.Count Then
                        Report(DiagnosticCodes.MalformedForm, item.Span,
                               "named argument ':" & argTok.Text & "' requires a value expression",
                               "example: (Model :vocab 32000 :d_model 512)")
                        Exit While
                    End If
                    If args.Count > named.Count Then
                        Report(DiagnosticCodes.MalformedForm, item.Span,
                               "named arguments cannot be mixed with positional arguments",
                               "pass every field by name: (Model :vocab 32000 :d_model 512)")
                    End If
                    Dim valueExpr = ParseExpr(list.Items(i + 1))
                    named.Add(New NamedArgumentNode(argTok.Text, valueExpr))
                    args.Add(valueExpr)
                    i += 2
                Else
                    If named.Count > 0 Then
                        Report(DiagnosticCodes.MalformedForm, item.Span,
                               "named arguments cannot be mixed with positional arguments",
                               "pass every field by name: (Model :vocab 32000 :d_model 512)")
                    End If
                    args.Add(ParseExpr(item))
                    i += 1
                End If
            End While
            Dim callNode = New CallExprNode(callee, args, list.Span)
            For Each na In named
                callNode.NamedArguments.Add(na)
            Next
            Return callNode
        End Function

        Private Function ParseAtomExpr(atom As SAtom) As ExprNode
            Dim tok = atom.Token
            Select Case tok.Kind
                Case TokenKind.Number, TokenKind.StringLiteral, TokenKind.CharLiteral, TokenKind.BoolLiteral
                    Return ParseLiteralToken(tok)
                Case TokenKind.ValueIdentifier
                    Return New NameExprNode(tok.Text, IdentifierKind.ValueIdentifier, Nothing, Nothing, tok.Span)
                Case TokenKind.TypeIdentifier
                    Return New NameExprNode(tok.Text, IdentifierKind.TypeOrConstructor, Nothing, Nothing, tok.Span)
                Case TokenKind.SymbolicIdentifier
                    Return New NameExprNode(tok.Text, IdentifierKind.Symbolic, Nothing, Nothing, tok.Span)
                Case TokenKind.FieldAccessor
                    Return New NameExprNode(tok.Text, IdentifierKind.FieldAccessor, Nothing, Nothing, tok.Span)
                Case TokenKind.QualifiedName
                    Return New NameExprNode(tok.Text, IdentifierKind.Qualified, tok.ModuleName, tok.MemberName, tok.Span)
                Case TokenKind.Keyword
                    Report(DiagnosticCodes.InvalidExpression, tok.Span,
                           String.Format("keyword '{0}' cannot be used as an expression", tok.Text),
                           "remove the keyword or use it in its valid syntactic position")
                    Return New ErrorExprNode("keyword in expression", tok.Span)
                Case Else
                    Report(DiagnosticCodes.InvalidExpression, tok.Span, "unexpected token in expression", "expected a literal, identifier or parenthesized form")
                    Return New ErrorExprNode("unexpected token", tok.Span)
            End Select
        End Function

        Private Function ParseLiteralToken(tok As Token) As LiteralExprNode
            Select Case tok.Kind
                Case TokenKind.Number
                    Dim n = tok.Number
                    If n Is Nothing Then
                        Return New IntegerLiteralExprNode(System.Numerics.BigInteger.Zero, String.Empty, tok.Text, tok.Span)
                    End If
                    If n.IsDecimal Then
                        Return New DecimalLiteralExprNode(n.FloatValue, n.Suffix, tok.Text, tok.Span)
                    End If
                    Return New IntegerLiteralExprNode(n.IntegerValue, n.Suffix, tok.Text, tok.Span)
                Case TokenKind.StringLiteral
                    Return New StringLiteralExprNode(tok.StringValue, tok.Text, tok.Span)
                Case TokenKind.CharLiteral
                    Return New CharLiteralExprNode(tok.CharValue, tok.CharCodePoint, tok.Text, tok.Span)
                Case TokenKind.BoolLiteral
                    Return New BoolLiteralExprNode(String.Equals(tok.Text, "true", StringComparison.Ordinal), tok.Text, tok.Span)
                Case Else
                    Report(DiagnosticCodes.InvalidExpression, tok.Span, "expected a literal token", "internal literal expectation mismatch")
                    Return New IntegerLiteralExprNode(System.Numerics.BigInteger.Zero, String.Empty, tok.Text, tok.Span)
            End Select
        End Function

        Private Function ParseIf(list As SList) As ExprNode
            If list.Items.Count <> 4 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "if requires exactly three arguments: condition, then expression, else expression", "example: (if (< x 0) 0 x)")
                Return New ErrorExprNode("malformed if", list.Span)
            End If
            Return New IfExprNode(ParseExpr(list.Items(1)), ParseExpr(list.Items(2)), ParseExpr(list.Items(3)), list.Span)
        End Function

        Private Function ParseWhen(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "when requires a condition and at least one body expression", "example: (when c (println 0))")
                Return New ErrorExprNode("malformed when", list.Span)
            End If
            Dim condition = ParseExpr(list.Items(1))
            Dim body As New List(Of ExprNode)()
            For i As Integer = 2 To list.Items.Count - 1
                body.Add(ParseExpr(list.Items(i)))
            Next
            Return New WhenExprNode(condition, body, list.Span)
        End Function

        Private Function ParseLet(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "let requires a binding list and at least one body expression", "example: (let ((x 1)) (+ x 1))")
                Return New ErrorExprNode("malformed let", list.Span)
            End If
            Dim bindingList = TryCast(list.Items(1), SList)
            If bindingList Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "let bindings must be a parenthesized list", "example: (let ((x 1) (y 2)) (+ x y))")
                Return New ErrorExprNode("invalid let bindings", list.Span)
            End If
            Dim bindings = ParseBindingList(bindingList)
            Dim body As New List(Of ExprNode)()
            For i As Integer = 2 To list.Items.Count - 1
                body.Add(ParseExpr(list.Items(i)))
            Next
            Return New LetExprNode(bindings, body, list.Span)
        End Function

        Private Function ParseBindingList(bindingList As SList) As List(Of BindingNode)
            Dim result As New List(Of BindingNode)()
            Dim pending As New List(Of AnnotationNode)()
            For Each item In bindingList.Items
                If IsAnnotationForm(item) Then
                    pending.Add(ParseAnnotation(DirectCast(item, SVector)))
                    Continue For
                End If
                Dim b = TryCast(item, SList)
                Dim isRebind = False
                Dim headTok = If(b IsNot Nothing AndAlso b.Items.Count >= 1, AtomToken(b.Items(0)), Nothing)
                If b IsNot Nothing AndAlso b.Items.Count >= 2 AndAlso headTok IsNot Nothing AndAlso
                   (headTok.Kind = TokenKind.Keyword OrElse headTok.Kind = TokenKind.ValueIdentifier) AndAlso
                   String.Equals(headTok.Text, "rebind", StringComparison.Ordinal) Then
                    isRebind = True
                    If b.Items.Count <> 3 AndAlso b.Items.Count <> 4 Then
                        Report(DiagnosticCodes.MalformedForm, item.Span, "rebind binding must be (rebind name value) or (rebind name Type value)", "example: (rebind x (+ x 1))")
                        Continue For
                    End If
                    Dim rtok = TryValueIdentifier(b.Items(1))
                    If rtok Is Nothing Then
                        Report(DiagnosticCodes.MalformedForm, b.Items(1).Span, "rebind target must be a lowercase value identifier", "example: (rebind x (+ x 1))")
                        Continue For
                    End If
                    Dim rb As BindingNode
                    If b.Items.Count = 3 Then
                        rb = New BindingNode(rtok.Text, Nothing, ParseExpr(b.Items(2)), b.Span, True)
                    Else
                        rb = New BindingNode(rtok.Text, ParseType(b.Items(2)), ParseExpr(b.Items(3)), b.Span, True)
                    End If
                    If pending.Count > 0 Then
                        rb.AttachAnnotations(pending)
                        pending.Clear()
                    End If
                    result.Add(rb)
                    Continue For
                End If
                If b Is Nothing OrElse (b.Items.Count <> 2 AndAlso b.Items.Count <> 3) Then
                    Report(DiagnosticCodes.MalformedForm, item.Span, "binding must be (name value), (name Type value), or (rebind name value)", "example: (x 1), (x Int 1), or (rebind x (+ x 1))")
                    Continue For
                End If
                Dim nameTok = TryValueIdentifier(b.Items(0))
                If nameTok Is Nothing Then
                    Report(DiagnosticCodes.MalformedForm, b.Items(0).Span, "binding name must be a lowercase value identifier", "example: (x 1)")
                    Continue For
                End If
                Dim binding As BindingNode
                If b.Items.Count = 2 Then
                    binding = New BindingNode(nameTok.Text, Nothing, ParseExpr(b.Items(1)), b.Span)
                Else
                    Dim typeNode = ParseType(b.Items(1))
                    Dim value = ParseExpr(b.Items(2))
                    binding = New BindingNode(nameTok.Text, typeNode, value, b.Span)
                End If
                If pending.Count > 0 Then
                    binding.AttachAnnotations(pending)
                    pending.Clear()
                End If
                result.Add(binding)
            Next
            If pending.Count > 0 Then
                Report(DiagnosticCodes.InvalidAnnotationPlacement, pending(0).Span,
                       "annotation has no binding target",
                       "place [@name ...] immediately before a (name value) binding")
            End If
            Return result
        End Function

        Private Function ParseFn(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "fn requires a parameter list and a body", "template: (fn (params...) [-> R] body...)")
                Return New ErrorExprNode("malformed fn", list.Span)
            End If
            Dim paramList = TryCast(list.Items(1), SList)
            If paramList Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "fn parameters must be enclosed in one parenthesized list", "example: (fn (x y) (+ x y)) or (fn ((x Int) (y Int)) -> Int (+ x y))")
                Return New ErrorExprNode("invalid fn parameters", list.Span)
            End If

            Dim parameters = ParseFnParameters(paramList)
            Dim idx As Integer = 2
            Dim returnType As TypeNode = Nothing

            If idx < list.Items.Count AndAlso IsKeywordNode(list.Items(idx), "->") Then
                idx += 1
                If idx >= list.Items.Count Then
                    Report(DiagnosticCodes.MalformedForm, list.Items(idx - 1).Span, "fn requires a return type after '->'", "example: (fn ((x Int)) -> Int x)")
                    Return New ErrorExprNode("missing fn return type", list.Span)
                End If
                returnType = ParseType(list.Items(idx))
                idx += 1
            End If

            If idx >= list.Items.Count Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "fn requires at least one body expression", "template: (fn (params...) [-> R] body...)")
                Return New ErrorExprNode("missing fn body", list.Span)
            End If

            Dim body As New List(Of ExprNode)()
            While idx < list.Items.Count
                body.Add(ParseExpr(list.Items(idx)))
                idx += 1
            End While
            Return New FnExprNode(parameters, returnType, body, list.Span)
        End Function

        Private Function ParseFnParameters(paramList As SList) As List(Of ParameterNode)
            Dim result As New List(Of ParameterNode)()
            Dim pending As New List(Of AnnotationNode)()
            For Each item In paramList.Items
                If IsAnnotationForm(item) Then
                    pending.Add(ParseAnnotation(DirectCast(item, SVector)))
                    Continue For
                End If
                Dim pNode As ParameterNode = Nothing
                Dim atom = TryCast(item, SAtom)
                If atom IsNot Nothing Then
                    If atom.Token.Kind = TokenKind.ValueIdentifier Then
                        pNode = New ParameterNode(atom.Token.Text, Nothing, atom.Span)
                    Else
                        Report(DiagnosticCodes.MalformedForm, atom.Span, "fn parameter must be a lowercase identifier or (name Type)", "example: (x) or ((x Int))")
                    End If
                Else
                    Dim p = TryCast(item, SList)
                    If p Is Nothing Then
                        Report(DiagnosticCodes.MalformedForm, item.Span, "annotated fn parameter must be written (name Type)", "example: (fn ((x Int)) -> Int x)")
                    Else
                        Dim innerPending As New List(Of AnnotationNode)()
                        Dim idx As Integer = 0
                        While idx < p.Items.Count AndAlso IsAnnotationForm(p.Items(idx))
                            innerPending.Add(ParseAnnotation(DirectCast(p.Items(idx), SVector)))
                            idx += 1
                        End While
                        If p.Items.Count - idx <> 2 Then
                            Report(DiagnosticCodes.MalformedForm, p.Span, "annotated fn parameter must be written (name Type)", "example: (fn ((x Int)) -> Int x)")
                        Else
                            Dim nameTok = TryValueIdentifier(p.Items(idx))
                            If nameTok Is Nothing Then
                                Report(DiagnosticCodes.MalformedForm, p.Items(idx).Span, "parameter name must be a lowercase value identifier", "example: (x Int)")
                            Else
                                pNode = New ParameterNode(nameTok.Text, ParseType(p.Items(idx + 1)), p.Span)
                                If innerPending.Count > 0 Then pNode.AttachAnnotations(innerPending)
                            End If
                        End If
                    End If
                End If
                If pNode IsNot Nothing Then
                    If pending.Count > 0 Then
                        pNode.AttachAnnotations(pending)
                        pending.Clear()
                    End If
                    result.Add(pNode)
                End If
            Next
            If pending.Count > 0 Then
                Report(DiagnosticCodes.InvalidAnnotationPlacement, pending(0).Span,
                       "annotation has no parameter target",
                       "place [@name ...] immediately before a fn parameter")
            End If
            Return result
        End Function

        Private Function ParseBlock(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "block requires a label and at least one body expression", "example: (block search (for (i xs) (when (p i) (return_from search i))) -1)")
                Return New ErrorExprNode("malformed block", list.Span)
            End If
            Dim labelTok = TryValueIdentifier(list.Items(1))
            If labelTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "block label must be a lowercase identifier", "example: (block found ...)")
                Return New ErrorExprNode("invalid block label", list.Span)
            End If
            Dim body As New List(Of ExprNode)()
            For i As Integer = 2 To list.Items.Count - 1
                body.Add(ParseExpr(list.Items(i)))
            Next
            Return New BlockExprNode(labelTok.Text, body, list.Span)
        End Function

        Private Function ParseReturnFrom(list As SList) As ExprNode
            If list.Items.Count <> 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "return_from requires a block label and a value expression", "example: (return_from search i)")
                Return New ErrorExprNode("malformed return-from", list.Span)
            End If
            Dim labelTok = TryValueIdentifier(list.Items(1))
            If labelTok Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "return_from label must be a lowercase identifier", "example: (return_from search i)")
                Return New ErrorExprNode("invalid return-from label", list.Span)
            End If
            Return New ReturnFromExprNode(labelTok.Text, ParseExpr(list.Items(2)), list.Span)
        End Function

        Private Function ParseTrap(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "trap requires a diagnostic code and a message expression",
                       "example: (trap E2013 ""shape mismatch"" (tensor_f64_shape x))")
                Return New ErrorExprNode("malformed trap", list.Span)
            End If
            Dim codeTok = AtomToken(list.Items(1))
            Dim code As String = If(codeTok IsNot Nothing, codeTok.Text, String.Empty)
            If Not System.Text.RegularExpressions.Regex.IsMatch(code, "^[A-Z][0-9]{3,4}$") Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "trap code must be a diagnostic code such as E2013",
                       "use a registered diagnostic code (see axc explain E2013)")
                Return New ErrorExprNode("invalid trap code", list.Span)
            End If
            Dim msgArgs As New List(Of ExprNode)()
            For i As Integer = 2 To list.Items.Count - 1
                msgArgs.Add(ParseExpr(list.Items(i)))
            Next
            Return New TrapExprNode(code, msgArgs, list.Span)
        End Function

        Private Function ParseDo(list As SList) As ExprNode
            If list.Items.Count < 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "do requires at least one body expression", "example: (do (println x) (+ x 1))")
                Return New ErrorExprNode("malformed do", list.Span)
            End If
            Dim body As New List(Of ExprNode)()
            For i As Integer = 1 To list.Items.Count - 1
                body.Add(ParseExpr(list.Items(i)))
            Next
            Return New DoExprNode(body, list.Span)
        End Function

        Private Function ParseLoop(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "loop requires a binding list and at least one body expression", "example: (loop ((i 0)) (if (= i n) i (recur (+ i 1))))")
                Return New ErrorExprNode("malformed loop", list.Span)
            End If
            Dim bindingList = TryCast(list.Items(1), SList)
            If bindingList Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "loop bindings must be a parenthesized list", "example: (loop ((i 0) (acc 0)) ...)")
                Return New ErrorExprNode("invalid loop bindings", list.Span)
            End If
            Dim bindings = ParseBindingList(bindingList)
            Dim body As New List(Of ExprNode)()
            For i As Integer = 2 To list.Items.Count - 1
                body.Add(ParseExpr(list.Items(i)))
            Next
            Return New LoopExprNode(bindings, body, list.Span)
        End Function

        Private Function ParseRecur(list As SList) As ExprNode
            Dim args As New List(Of ExprNode)()
            For i As Integer = 1 To list.Items.Count - 1
                args.Add(ParseExpr(list.Items(i)))
            Next
            Return New RecurExprNode(args, list.Span)
        End Function

        Private Function ParseFor(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "for requires a (pattern collection) binder and at least one body expression", "example: (for (x xs) (println x))")
                Return New ErrorExprNode("malformed for", list.Span)
            End If
            Dim binder = TryCast(list.Items(1), SList)
            If binder Is Nothing OrElse binder.Items.Count <> 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "for binder must be written (pattern collection)", "examples: (i (range 0 n)) or ((k v) m)")
                Return New ErrorExprNode("invalid for binder", list.Span)
            End If
            Dim pattern = ParsePattern(binder.Items(0))
            If Not IsIrrefutablePattern(pattern) Then
                Report(DiagnosticCodes.InvalidPattern, pattern.Span,
                       "for binder pattern must be irrefutable",
                       "use a variable, _, a tuple of irrefutable patterns, or (as name irrefutable-pattern)")
            End If
            Dim collection = ParseExpr(binder.Items(1))
            Dim body As New List(Of ExprNode)()
            For i As Integer = 2 To list.Items.Count - 1
                body.Add(ParseExpr(list.Items(i)))
            Next
            Return New ForExprNode(pattern, collection, body, list.Span)
        End Function

        Private Function ParseForCollect(list As SList) As ExprNode
            If list.Items.Count <> 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "for_collect requires (pattern collection) and exactly one body expression", "example: (for_collect (x xs) (* x x))")
                Return New ErrorExprNode("malformed for_collect", list.Span)
            End If
            Dim binder = TryCast(list.Items(1), SList)
            If binder Is Nothing OrElse binder.Items.Count <> 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Items(1).Span, "for_collect binder must be written (pattern collection)", "example: (for_collect (x xs) (* x x))")
                Return New ErrorExprNode("invalid for_collect binder", list.Span)
            End If
            Dim pattern = ParsePattern(binder.Items(0))
            If Not IsIrrefutablePattern(pattern) Then
                Report(DiagnosticCodes.InvalidPattern, pattern.Span,
                       "for_collect binder pattern must be irrefutable",
                       "use a variable, _, a tuple of irrefutable patterns, or (as name irrefutable-pattern)")
            End If
            Dim collection = ParseExpr(binder.Items(1))
            Dim body = ParseExpr(list.Items(2))
            Return New ForCollectExprNode(pattern, collection, body, list.Span)
        End Function

        Private Function ParseWhile(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "while requires a condition and at least one body expression", "example: (while (< i n) ...)")
                Return New ErrorExprNode("malformed while", list.Span)
            End If
            Dim condition = ParseExpr(list.Items(1))
            Dim body As New List(Of ExprNode)()
            For i As Integer = 2 To list.Items.Count - 1
                body.Add(ParseExpr(list.Items(i)))
            Next
            Return New WhileExprNode(condition, body, list.Span)
        End Function

        Private Function ParseMatch(list As SList) As ExprNode
            If list.Items.Count < 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "match requires a scrutinee and at least one clause", "example: (match x ((Some n) n) (None 0))")
                Return New ErrorExprNode("malformed match", list.Span)
            End If
            Dim scrutinee = ParseExpr(list.Items(1))
            Dim clauses As New List(Of MatchClauseNode)()
            For i As Integer = 2 To list.Items.Count - 1
                Dim clauseNode = TryCast(list.Items(i), SList)
                If clauseNode Is Nothing OrElse clauseNode.Items.Count < 2 Then
                    Report(DiagnosticCodes.MalformedForm, list.Items(i).Span, "match clause must be (pattern body...)", "example: ((Some n) n)")
                    Continue For
                End If
                Dim pattern = ParsePattern(clauseNode.Items(0))
                Dim body As New List(Of ExprNode)()
                For j As Integer = 1 To clauseNode.Items.Count - 1
                    body.Add(ParseExpr(clauseNode.Items(j)))
                Next
                clauses.Add(New MatchClauseNode(pattern, body, clauseNode.Span))
            Next
            Return New MatchExprNode(scrutinee, clauses, list.Span)
        End Function

        Private Function ParseCond(list As SList) As ExprNode
            If list.Items.Count < 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "cond requires clauses and a final (else expr) clause", "example: (cond (c1 e1) (else e2))")
                Return New ErrorExprNode("malformed cond", list.Span)
            End If

            Dim clauses As New List(Of CondClauseNode)()
            Dim elseBody As ExprNode = Nothing
            Dim lastIndex = list.Items.Count - 1

            For i As Integer = 1 To list.Items.Count - 1
                Dim clauseNode = TryCast(list.Items(i), SList)
                If clauseNode Is Nothing OrElse clauseNode.Items.Count <> 2 Then
                    Report(DiagnosticCodes.MalformedForm, list.Items(i).Span, "cond clause must be written (condition result) or (else result)", "example: (cond ((> x 0) 1) (else 0))")
                    Continue For
                End If

                If IsKeywordNode(clauseNode.Items(0), "else") Then
                    If i <> lastIndex Then
                        Report(DiagnosticCodes.MalformedForm, clauseNode.Span, "else clause must be the last cond clause", "move (else expr) to the end")
                    End If
                    If elseBody IsNot Nothing Then
                        Report(DiagnosticCodes.MalformedForm, clauseNode.Span, "duplicate else clause in cond", "cond accepts exactly one else clause")
                    Else
                        elseBody = ParseExpr(clauseNode.Items(1))
                    End If
                Else
                    Dim condition = ParseExpr(clauseNode.Items(0))
                    Dim result = ParseExpr(clauseNode.Items(1))
                    clauses.Add(New CondClauseNode(condition, result, clauseNode.Span))
                End If
            Next

            If elseBody Is Nothing Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "cond requires a final (else expr) clause", "add (else default-value) as the last clause")
                elseBody = New ErrorExprNode("missing else clause", list.Span)
            End If

            Return New CondExprNode(clauses, elseBody, list.Span)
        End Function

        Private Function ParseLogical(list As SList, op As LogicalOperatorKind) As ExprNode
            Dim operands As New List(Of ExprNode)()
            For i As Integer = 1 To list.Items.Count - 1
                operands.Add(ParseExpr(list.Items(i)))
            Next
            Return New LogicalExprNode(op, operands, list.Span)
        End Function

        Private Function ParseSet(list As SList) As ExprNode
            If list.Items.Count <> 3 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "set! must be written (set! (at ...) value)", "example: (set! (at v i) 42)")
                Return New ErrorExprNode("malformed set!", list.Span)
            End If
            Dim place = ParsePlace(list.Items(1))
            Dim value = ParseExpr(list.Items(2))
            If place Is Nothing Then
                Return New ErrorExprNode("invalid set! place", list.Span)
            End If
            Return New SetExprNode(place, value, list.Span)
        End Function

        Private Function ParsePlace(node As SExpr) As PlaceNode
            Dim list = TryCast(node, SList)
            If list Is Nothing OrElse list.Items.Count = 0 OrElse Not IsKeywordNode(list.Items(0), "at") Then
                Report(DiagnosticCodes.MalformedForm, node.Span, "set! target must be an (at ...) place", "example: (set! (at v i) 42)")
                Return Nothing
            End If
            If list.Items.Count < 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "at place requires at least one argument", "example: (at v i) or (at r)")
                Return Nothing
            End If
            Dim args As New List(Of ExprNode)()
            For i As Integer = 1 To list.Items.Count - 1
                args.Add(ParseExpr(list.Items(i)))
            Next
            Return New AtPlaceNode(args, list.Span)
        End Function

        Private Function ParseAtExpr(list As SList) As ExprNode
            If list.Items.Count < 2 Then
                Report(DiagnosticCodes.MalformedForm, list.Span, "at requires at least one argument", "examples: (at r) for Ref, (at v i) for indexing")
                Return New ErrorExprNode("malformed at", list.Span)
            End If
            Dim args As New List(Of ExprNode)()
            For i As Integer = 1 To list.Items.Count - 1
                args.Add(ParseExpr(list.Items(i)))
            Next
            Return New AtExprNode(args, list.Span)
        End Function

        Private Function ParseVectorLiteral(vec As SVector) As ExprNode
            Dim items As New List(Of ExprNode)()
            For Each item In vec.Items
                items.Add(ParseExpr(item))
            Next
            Return New VecLiteralExprNode(items, vec.Span)
        End Function

        Private Function ParseSetLiteral(setNode As SSet) As ExprNode
            Dim items As New List(Of ExprNode)()
            For Each item In setNode.Items
                items.Add(ParseExpr(item))
            Next
            Return New SetLiteralExprNode(items, setNode.Span)
        End Function

        Private Function ParseMapLiteral(mapNode As SMap) As ExprNode
            Dim entries As New List(Of MapEntryNode)()
            Dim i As Integer = 0
            While i < mapNode.Items.Count
                Dim keyExpr = ParseExpr(mapNode.Items(i))
                If i + 1 >= mapNode.Items.Count Then
                    Report(DiagnosticCodes.MalformedForm, mapNode.Items(i).Span, "map literal has a key without a value", "map literals alternate key value: {k1 v1 k2 v2}")
                    Dim missing As New ErrorExprNode("missing map value", mapNode.Items(i).Span)
                    entries.Add(New MapEntryNode(keyExpr, missing, keyExpr.Span))
                    i += 1
                Else
                    Dim valueExpr = ParseExpr(mapNode.Items(i + 1))
                    Dim entrySpan = New SourceSpan(keyExpr.Span.Start, valueExpr.Span.EndPosition)
                    entries.Add(New MapEntryNode(keyExpr, valueExpr, entrySpan))
                    i += 2
                End If
            End While
            Return New MapLiteralExprNode(entries, mapNode.Span)
        End Function

        ' -----------------------------------------------------------------
        ' Patterns
        ' -----------------------------------------------------------------

        Private Function ParsePattern(node As SExpr) As PatternNode
            Dim atom = TryCast(node, SAtom)
            If atom IsNot Nothing Then
                Dim tok = atom.Token
                Select Case tok.Kind
                    Case TokenKind.Keyword
                        If tok.Text = "_" Then
                            Return New WildcardPatternNode(tok.Span)
                        End If
                        Report(DiagnosticCodes.InvalidPattern, tok.Span,
                               String.Format("keyword '{0}' cannot be used as a pattern", tok.Text),
                               "use _, a lowercase variable, a literal, a constructor pattern, (as name pattern) or (guard pattern expr)")
                        Return New ErrorPatternNode("keyword in pattern", tok.Span)
                    Case TokenKind.Number, TokenKind.StringLiteral, TokenKind.CharLiteral, TokenKind.BoolLiteral
                        Return New LiteralPatternNode(ParseLiteralToken(tok), tok.Span)
                    Case TokenKind.ValueIdentifier
                        Return New VariablePatternNode(tok.Text, tok.Span)
                    Case TokenKind.TypeIdentifier
                        ' Nullary constructor pattern, e.g. None / Nil / Lt.
                        Return New ConstructorPatternNode(tok.Text, New List(Of PatternNode)(), tok.Span)
                    Case Else
                        Report(DiagnosticCodes.InvalidPattern, tok.Span, "invalid atom in pattern", "patterns use _, variables, literals, constructors, tuples, as or guard")
                        Return New ErrorPatternNode("invalid pattern atom", tok.Span)
                End Select
            End If

            Dim vec = TryCast(node, SVector)
            Dim map = TryCast(node, SMap)
            Dim setNode = TryCast(node, SSet)
            If vec IsNot Nothing OrElse map IsNot Nothing OrElse setNode IsNot Nothing Then
                Report(DiagnosticCodes.InvalidPattern, node.Span, "collection literals cannot be used as patterns", "use literals, constructors, tuples, variables or _")
                Return New ErrorPatternNode("collection literal pattern", node.Span)
            End If

            Dim list = TryCast(node, SList)
            If list Is Nothing Then
                Report(DiagnosticCodes.InvalidPattern, node.Span, "expected a pattern", "patterns use _, variables, literals, constructors, tuples, as or guard")
                Return New ErrorPatternNode("expected pattern", node.Span)
            End If

            If list.Items.Count = 0 Then
                Dim unit = New UnitLiteralExprNode("()", list.Span)
                Return New LiteralPatternNode(unit, list.Span)
            End If

            Dim headTok = AtomToken(list.Items(0))
            If headTok IsNot Nothing AndAlso headTok.Kind = TokenKind.Keyword Then
                Select Case headTok.Text
                    Case "as"
                        If list.Items.Count <> 3 Then
                            Report(DiagnosticCodes.InvalidPattern, list.Span, "as pattern must be written (as name pattern)", "example: (as l (Cons _ _))")
                            Return New ErrorPatternNode("malformed as pattern", list.Span)
                        End If
                        Dim nameTok = TryValueIdentifier(list.Items(1))
                        If nameTok Is Nothing Then
                            Report(DiagnosticCodes.InvalidPattern, list.Items(1).Span, "as pattern requires a lowercase binding name", "example: (as l (Cons _ _))")
                            Return New ErrorPatternNode("invalid as binding", list.Span)
                        End If
                        Dim inner = ParsePattern(list.Items(2))
                        Return New AsPatternNode(nameTok.Text, inner, list.Span)
                    Case "guard"
                        If list.Items.Count <> 3 Then
                            Report(DiagnosticCodes.InvalidPattern, list.Span, "guard pattern must be written (guard pattern condition)", "example: (guard (Some n) (> n 0))")
                            Return New ErrorPatternNode("malformed guard pattern", list.Span)
                        End If
                        Dim inner = ParsePattern(list.Items(1))
                        Dim condition = ParseExpr(list.Items(2))
                        Return New GuardPatternNode(inner, condition, list.Span)
                    Case Else
                        Report(DiagnosticCodes.InvalidPattern, headTok.Span,
                               String.Format("keyword '{0}' cannot begin a pattern", headTok.Text),
                               "only as and guard introduce keyword patterns; constructors start with an uppercase name")
                        Return New ErrorPatternNode("invalid keyword pattern", list.Span)
                End Select
            End If

            If headTok IsNot Nothing AndAlso headTok.Kind = TokenKind.TypeIdentifier Then
                Dim args As New List(Of PatternNode)()
                For i As Integer = 1 To list.Items.Count - 1
                    args.Add(ParsePattern(list.Items(i)))
                Next
                Return New ConstructorPatternNode(headTok.Text, args, list.Span)
            End If

            ' Otherwise this is a tuple pattern (the first element is not an uppercase constructor name).
            Dim elements As New List(Of PatternNode)()
            For Each item In list.Items
                elements.Add(ParsePattern(item))
            Next
            Return New TuplePatternNode(elements, list.Span)
        End Function

        ' -----------------------------------------------------------------
        ' Types
        ' -----------------------------------------------------------------

        Private Function ParseType(node As SExpr) As TypeNode
            Dim atom = TryCast(node, SAtom)
            If atom IsNot Nothing Then
                Dim tok = atom.Token
                Select Case tok.Kind
                    Case TokenKind.ValueIdentifier
                        Return New NamedTypeNode(tok.Text, True, tok.Span)
                    Case TokenKind.TypeIdentifier
                        Return New NamedTypeNode(tok.Text, False, tok.Span)
                    Case Else
                        Report(DiagnosticCodes.InvalidType, tok.Span, "expected a type name or type variable", "examples: Int, Str, (Vec Int), (-> A B R), ()")
                        Return New ErrorTypeNode("invalid type atom", tok.Span)
                End Select
            End If

            Dim vec = TryCast(node, SVector)
            Dim map = TryCast(node, SMap)
            Dim setNode = TryCast(node, SSet)
            If vec IsNot Nothing OrElse map IsNot Nothing OrElse setNode IsNot Nothing Then
                Report(DiagnosticCodes.InvalidType, node.Span, "collection literals cannot be used as types", "use type names or parenthesized type forms")
                Return New ErrorTypeNode("collection literal type", node.Span)
            End If

            Dim list = TryCast(node, SList)
            If list Is Nothing Then
                Report(DiagnosticCodes.InvalidType, node.Span, "expected a type", "examples: Int, Str, (Vec Int), (-> A B R), ()")
                Return New ErrorTypeNode("expected type", node.Span)
            End If

            If list.Items.Count = 0 Then
                Return New UnitTypeNode(list.Span)
            End If

            Dim headTok = AtomToken(list.Items(0))
            If headTok Is Nothing Then
                Report(DiagnosticCodes.InvalidType, list.Items(0).Span, "type form must start with a type name, Tuple, or ->", "examples: (Vec Int), (Map K V), (Tuple A B), (-> A B R)")
                Return New ErrorTypeNode("invalid type head", list.Span)
            End If

            If headTok.Kind = TokenKind.Keyword AndAlso headTok.Text = "->" Then
                If list.Items.Count < 2 Then
                    Report(DiagnosticCodes.InvalidType, list.Span, "function type requires at least a return type: (-> R)", "example: (-> Int Int Bool) or (-> R) for zero arguments")
                    Return New ErrorTypeNode("empty function type", list.Span)
                End If
                Dim allTypes As New List(Of TypeNode)()
                For i As Integer = 1 To list.Items.Count - 1
                    allTypes.Add(ParseType(list.Items(i)))
                Next
                Dim returnType = allTypes(allTypes.Count - 1)
                Dim paramTypes As New List(Of TypeNode)()
                For i As Integer = 0 To allTypes.Count - 2
                    paramTypes.Add(allTypes(i))
                Next
                Return New FunctionTypeNode(paramTypes, returnType, list.Span)
            End If

            If headTok.Kind = TokenKind.TypeIdentifier Then
                Dim args As New List(Of TypeNode)()
                For i As Integer = 1 To list.Items.Count - 1
                    args.Add(ParseType(list.Items(i)))
                Next
                If String.Equals(headTok.Text, "Tuple", StringComparison.Ordinal) Then
                    Return New TupleTypeNode(args, list.Span)
                End If
                Return New TypeApplicationNode(headTok.Text, args, list.Span)
            End If

            Report(DiagnosticCodes.InvalidType, headTok.Span,
                   "type form must start with an uppercase type name, Tuple, or ->",
                   "examples: (Vec Int), (Map K V), (Tuple A B), (-> A B R)")
            Return New ErrorTypeNode("invalid type form", list.Span)
        End Function

        ' -----------------------------------------------------------------
        ' Shared helpers
        ' -----------------------------------------------------------------

        Private Sub Report(code As String, span As SourceSpan, message As String, Optional hint As String = Nothing)
            _diagnostics.AddError(code, span, message, hint)
        End Sub

        Private Shared Function AtomToken(node As SExpr) As Token
            Dim atom = TryCast(node, SAtom)
            If atom Is Nothing Then Return Nothing
            Return atom.Token
        End Function

        Private Shared Function TryValueIdentifier(node As SExpr) As Token
            Dim tok = AtomToken(node)
            If tok IsNot Nothing AndAlso tok.Kind = TokenKind.ValueIdentifier Then Return tok
            Return Nothing
        End Function

        Private Shared Function IsKeywordNode(node As SExpr, keyword As String) As Boolean
            Dim tok = AtomToken(node)
            Return tok IsNot Nothing AndAlso tok.Kind = TokenKind.Keyword AndAlso String.Equals(tok.Text, keyword, StringComparison.Ordinal)
        End Function

        Private Shared Function IsSymbolicAtom(node As SExpr, text As String) As Boolean
            Dim tok = AtomToken(node)
            Return tok IsNot Nothing AndAlso tok.Kind = TokenKind.SymbolicIdentifier AndAlso String.Equals(tok.Text, text, StringComparison.Ordinal)
        End Function

        ' -----------------------------------------------------------------
        ' Annotations: [@name content...]
        ' -----------------------------------------------------------------

        Private Shared Function IsAnnotationForm(node As SExpr) As Boolean
            Dim vec = TryCast(node, SVector)
            If vec Is Nothing OrElse vec.Items.Count = 0 Then Return False
            Dim head = AtomToken(vec.Items(0))
            Return head IsNot Nothing AndAlso head.Kind = TokenKind.Annotation
        End Function

        Private Function ParseAnnotation(vec As SVector) As AnnotationNode
            Dim head = AtomToken(vec.Items(0))
            Dim name = head.Text.Substring(1)
            Dim args As New List(Of Object)()
            For i As Integer = 1 To vec.Items.Count - 1
                args.Add(NormalizeAnnotationValue(vec.Items(i)))
            Next
            Return New AnnotationNode(name, args, vec.Span)
        End Function

        Private Shared Function NormalizeAnnotationValue(node As SExpr) As Object
            Dim atom = TryCast(node, SAtom)
            If atom IsNot Nothing Then
                Dim tok = atom.Token
                Select Case tok.Kind
                    Case TokenKind.StringLiteral
                        Return If(tok.StringValue, String.Empty)
                    Case TokenKind.BoolLiteral
                        Return String.Equals(tok.Text, "true", StringComparison.Ordinal)
                    Case TokenKind.Number
                        If tok.Number IsNot Nothing Then
                            If tok.Number.HasIntegerValue Then Return tok.Number.IntegerValue
                            If tok.Number.HasFloatValue Then Return tok.Number.FloatValue
                        End If
                        Return tok.Text
                    Case TokenKind.CharLiteral
                        Return If(tok.CharValue, String.Empty)
                    Case Else
                        Return tok.Text
                End Select
            End If

            Dim items As List(Of SExpr) = Nothing
            Dim vec = TryCast(node, SVector)
            If vec IsNot Nothing Then
                items = vec.Items
            Else
                Dim list = TryCast(node, SList)
                If list IsNot Nothing Then
                    items = list.Items
                Else
                    Dim map = TryCast(node, SMap)
                    If map IsNot Nothing Then items = map.Items
                End If
            End If
            If items IsNot Nothing Then
                Dim values As New List(Of Object)()
                For Each item In items
                    values.Add(NormalizeAnnotationValue(item))
                Next
                Return values
            End If

            Dim setNode = TryCast(node, SSet)
            If setNode IsNot Nothing Then
                Dim values As New List(Of Object)()
                For Each item In setNode.Items
                    values.Add(NormalizeAnnotationValue(item))
                Next
                Return values
            End If

            Return node.Span.ToString()
        End Function

        Private Shared Function IsIrrefutablePattern(pattern As PatternNode) As Boolean
            Dim wildcard = TryCast(pattern, WildcardPatternNode)
            If wildcard IsNot Nothing Then Return True
            Dim variable = TryCast(pattern, VariablePatternNode)
            If variable IsNot Nothing Then Return True
            Dim asPattern = TryCast(pattern, AsPatternNode)
            If asPattern IsNot Nothing Then Return IsIrrefutablePattern(asPattern.Pattern)
            Dim tuplePattern = TryCast(pattern, TuplePatternNode)
            If tuplePattern IsNot Nothing Then
                For Each element In tuplePattern.Elements
                    If Not IsIrrefutablePattern(element) Then Return False
                Next
                Return True
            End If
            Return False
        End Function
    End Class

End Namespace
