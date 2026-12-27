Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Collections.Generic
Imports System.Globalization
Imports System.Linq
Imports System.Numerics
Imports System.Text
Imports Axiom.Diagnostics
Imports Axiom.Syntax

Namespace CodeGen

    ''' <summary>One v2 typed command-line parameter discovered from [@argument]/[@parameter] annotations.</summary>
    Public NotInheritable Class CliArgumentModel
        Public Property ParameterName As String = String.Empty
        Public Property Token As String = String.Empty
        Public Property Kind As String = String.Empty ' Str, Int, F64, Bool
        Public Property IsOpt As Boolean
        Public Property Required As Boolean
        Public Property IsOptional As Boolean
        Public Property HasDefault As Boolean
        Public Property DefaultLiteral As String = String.Empty
        Public Property DefaultText As String = String.Empty
        Public Property Description As String = String.Empty
    End Class

    ''' <summary>One CLI subcommand discovered from [@export_api ...] on a defn.</summary>
    Public NotInheritable Class CliCommandModel
        Public Property Name As String = String.Empty
        Public Property FunctionName As String = String.Empty
        Public Property Description As String = String.Empty
        Public Property Usage As String = String.Empty
        Public Property Example As String = String.Empty
        Public Property Note As String = String.Empty
        Public Property ReturnsUnit As Boolean
        Public Property Arguments As New List(Of CliArgumentModel)()
    End Class

    ''' <summary>One RunCLI-style hook discovered from [@execute_*] on a defn.</summary>
    Public NotInheritable Class CliHookModel
        Public Property Kind As String = String.Empty ' empty, file, not_found, query
        Public Property FunctionName As String = String.Empty
        Public Property ReturnsUnit As Boolean
    End Class

    ''' <summary>Compile-time CLI model (the AXIOM replacement for scibasic reflection metadata).</summary>
    Public NotInheritable Class CliModel
        Public Property ToolName As String = "axiom-cli"
        Public Property Description As String = String.Empty
        Public Property Commands As New List(Of CliCommandModel)()
        Public Property Hooks As New Dictionary(Of String, CliHookModel)(StringComparer.Ordinal)
        Public Property HasContainerAnnotation As Boolean
    End Class

    ''' <summary>
    ''' Discovers CLI v2 metadata from annotations:
    '''   [@cli "Tool" "description"] on module, [@export_api "/cmd"], [@description], [@usage],
    '''   [@example], [@note] on command defn, [@argument "--token" "doc" [default]] / [@parameter "--alias"]
    '''   on parameters, and [@execute_empty]/[@execute_file]/[@execute_not_found]/[@execute_query] hooks.
    ''' </summary>
    Public NotInheritable Class CliModelBuilder

        Private Shared ReadOnly ParamKindNames As New HashSet(Of String)(StringComparer.Ordinal) From {"Str", "Int", "F64", "Bool"}
        Private Shared ReadOnly HookAnnotations As New Dictionary(Of String, String)(StringComparer.Ordinal) From {
            {"execute_empty", "empty"},
            {"execute_file", "file"},
            {"execute_not_found", "not_found"},
            {"execute_query", "query"}
        }
        Private Shared ReadOnly CliMetadataAnnotations As New HashSet(Of String)(StringComparer.Ordinal) From {
            "description", "usage", "example", "note", "argument", "parameter"
        }

        Private NotInheritable Class Context
            Public Property Model As New CliModel()
            Public Property Diagnostics As List(Of AxiomDiagnostic)
            Public ReadOnly Property CommandNames As New HashSet(Of String)(StringComparer.OrdinalIgnoreCase)
        End Class

        Public Shared Function Build(units As IEnumerable(Of KeyValuePair(Of String, ProgramNode)),
                                     defaultToolName As String,
                                     diagnostics As List(Of AxiomDiagnostic)) As CliModel
            Dim ctx As New Context With {
                .Diagnostics = If(diagnostics, New List(Of AxiomDiagnostic)())
            }
            ctx.Model.ToolName = If(String.IsNullOrWhiteSpace(defaultToolName), "axiom-cli", defaultToolName)
            If units IsNot Nothing Then
                For Each unit In units
                    If unit.Value Is Nothing Then Continue For
                    CollectForms(ctx, unit.Value.Forms, If(unit.Key, "<memory>"))
                Next
            End If
            Return ctx.Model
        End Function

        Private Shared Function FindAnnotation(annotations As IEnumerable(Of AnnotationNode), name As String) As AnnotationNode
            If annotations Is Nothing Then Return Nothing
            For Each a In annotations
                If String.Equals(a.Name, name, StringComparison.Ordinal) Then Return a
            Next
            Return Nothing
        End Function

        Private Shared Function CountAnnotations(annotations As IEnumerable(Of AnnotationNode), name As String) As Integer
            Dim n = 0
            If annotations IsNot Nothing Then
                For Each a In annotations
                    If String.Equals(a.Name, name, StringComparison.Ordinal) Then n += 1
                Next
            End If
            Return n
        End Function

        Private Shared Sub AddError(ctx As Context, fileName As String, span As SourceSpan, message As String, Optional hint As String = Nothing)
            Dim h = If(String.IsNullOrWhiteSpace(hint),
                       "use [@cli], [@export_api ""/name""], [@description], [@usage], [@argument ""--token"" ""doc"" [default]] and [@execute_*] hooks; see bcl/skill/command-line.md",
                       hint)
            ctx.Diagnostics.Add(New AxiomDiagnostic(If(fileName, "<memory>"), DiagnosticCodes.InvalidCliAnnotation, "error", span, message, h))
        End Sub

        Private Shared Sub CollectForms(ctx As Context, forms As IEnumerable(Of AstNode), fileName As String)
            If forms Is Nothing Then Return
            For Each form In forms
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then
                    ProcessModuleAnnotations(ctx, modDecl, fileName)
                    CollectForms(ctx, modDecl.Forms, fileName)
                    Continue For
                End If
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then
                    ProcessDefn(ctx, defn, fileName)
                End If
            Next
        End Sub

        Private Shared Sub ProcessModuleAnnotations(ctx As Context, modDecl As ModuleDeclaration, fileName As String)
            If modDecl.Annotations Is Nothing Then Return
            For Each ann In modDecl.Annotations
                If Not String.Equals(ann.Name, "cli", StringComparison.Ordinal) Then Continue For
                If ctx.Model.HasContainerAnnotation Then
                    AddError(ctx, fileName, ann.Span, "duplicate [@cli] container annotation; declare it on a single module")
                    Continue For
                End If
                If ann.Arguments.Count > 2 Then
                    AddError(ctx, fileName, ann.Span, "[@cli] accepts at most two string arguments: tool name and description")
                End If
                Dim toolName = ctx.Model.ToolName
                Dim description = String.Empty
                If ann.Arguments.Count >= 1 Then
                    If TypeOf ann.Arguments(0) Is String Then
                        Dim s = DirectCast(ann.Arguments(0), String).Trim()
                        If s.Length > 0 Then toolName = s Else AddError(ctx, fileName, ann.Span, "[@cli] tool name cannot be empty")
                    Else
                        AddError(ctx, fileName, ann.Span, "[@cli] first argument must be the tool name string")
                    End If
                End If
                If ann.Arguments.Count >= 2 Then
                    If TypeOf ann.Arguments(1) Is String Then
                        description = DirectCast(ann.Arguments(1), String)
                    Else
                        AddError(ctx, fileName, ann.Span, "[@cli] second argument must be the description string")
                    End If
                End If
                ctx.Model.ToolName = toolName
                ctx.Model.Description = description
                ctx.Model.HasContainerAnnotation = True
            Next
        End Sub

        Private Shared Sub ProcessDefn(ctx As Context, defn As DefnDeclaration, fileName As String)
            If String.Equals(defn.Name, "main", StringComparison.Ordinal) Then
                AddError(ctx, fileName, defn.Span, "axc cli generates main; remove (defn main ...) from CLI sources",
                         "keep only [@export_api] command defns and optional [@execute_*] hooks; axc cli emits the entry point")
                Return
            End If
            Dim exportAnn = FindAnnotation(defn.Annotations, "export_api")
            Dim hookAnns As New List(Of AnnotationNode)()
            If defn.Annotations IsNot Nothing Then
                For Each a In defn.Annotations
                    If HookAnnotations.ContainsKey(a.Name) Then hookAnns.Add(a)
                Next
            End If

            If hookAnns.Count > 0 Then
                If exportAnn IsNot Nothing Then
                    AddError(ctx, fileName, hookAnns(0).Span, "a defn cannot be both a [@export_api] command and an [@execute_*] hook")
                    Return
                End If
                If hookAnns.Count > 1 Then
                    AddError(ctx, fileName, hookAnns(1).Span, "a defn may carry only one [@execute_*] hook annotation")
                    Return
                End If
                ProcessHook(ctx, defn, hookAnns(0), fileName)
                Return
            End If

            If exportAnn IsNot Nothing Then
                ProcessCommand(ctx, defn, exportAnn, fileName)
                Return
            End If

            Dim metadata = FirstCliMetadataAnnotation(defn.Annotations)
            If metadata IsNot Nothing Then
                AddError(ctx, fileName, metadata.Span,
                         "CLI annotation [@" & metadata.Name & "] requires [@export_api ""/command""] on the defn '" & defn.Name & "'",
                         "add [@export_api ""/command""] before the defn annotations, or move the annotation to a CLI command")
            End If
        End Sub

        Private Shared Function FirstCliMetadataAnnotation(annotations As IEnumerable(Of AnnotationNode)) As AnnotationNode
            If annotations Is Nothing Then Return Nothing
            For Each a In annotations
                If CliMetadataAnnotations.Contains(a.Name) Then Return a
            Next
            Return Nothing
        End Function

        Private Shared Function ClassifyReturnType(t As TypeNode) As String
            If t Is Nothing Then Return Nothing
            If TypeOf t Is UnitTypeNode Then Return "Unit"
            Dim named = TryCast(t, NamedTypeNode)
            If named IsNot Nothing Then
                If String.Equals(named.Name, "Unit", StringComparison.Ordinal) Then Return "Unit"
                If String.Equals(named.Name, "Int", StringComparison.Ordinal) Then Return "Int"
            End If
            Return Nothing
        End Function

        Private Shared Function ClassifyParamType(t As TypeNode, ByRef kind As String, ByRef isOpt As Boolean) As Boolean
            kind = String.Empty
            isOpt = False
            Dim named = TryCast(t, NamedTypeNode)
            If named IsNot Nothing Then
                If ParamKindNames.Contains(named.Name) Then
                    kind = named.Name
                    Return True
                End If
                Return False
            End If
            Dim app = TryCast(t, TypeApplicationNode)
            If app IsNot Nothing AndAlso String.Equals(app.Name, "Opt", StringComparison.Ordinal) AndAlso app.Arguments.Count = 1 Then
                Dim inner = TryCast(app.Arguments(0), NamedTypeNode)
                If inner IsNot Nothing AndAlso ParamKindNames.Contains(inner.Name) Then
                    kind = inner.Name
                    isOpt = True
                    Return True
                End If
            End If
            Return False
        End Function

        Private Shared Sub ProcessHook(ctx As Context, defn As DefnDeclaration, hookAnn As AnnotationNode, fileName As String)
            Dim hookKind = HookAnnotations(hookAnn.Name)
            Dim returnKind = ClassifyReturnType(defn.ReturnType)
            If returnKind Is Nothing Then
                AddError(ctx, fileName, defn.Span, "[@" & hookAnn.Name & "] hook '" & defn.Name & "' must return Int or Unit")
                Return
            End If
            Dim needsPath = Not String.Equals(hookKind, "empty", StringComparison.Ordinal)
            If needsPath Then
                If defn.Parameters.Count <> 1 Then
                    AddError(ctx, fileName, defn.Span, "[@" & hookAnn.Name & "] hook '" & defn.Name & "' must take exactly one Str parameter")
                    Return
                End If
                Dim pKind As String = Nothing
                Dim pIsOpt As Boolean = False
                If Not ClassifyParamType(defn.Parameters(0).TypeAnnotation, pKind, pIsOpt) OrElse
                   Not String.Equals(pKind, "Str", StringComparison.Ordinal) OrElse pIsOpt Then
                    AddError(ctx, fileName, defn.Parameters(0).Span, "[@" & hookAnn.Name & "] hook parameter '" & defn.Parameters(0).Name & "' must have type Str")
                    Return
                End If
            Else
                If defn.Parameters.Count <> 0 Then
                    AddError(ctx, fileName, defn.Span, "[@execute_empty] hook '" & defn.Name & "' must take no parameters")
                    Return
                End If
            End If
            If ctx.Model.Hooks.ContainsKey(hookKind) Then
                AddError(ctx, fileName, hookAnn.Span, "duplicate [@" & hookAnn.Name & "] hook; the first definition '" & ctx.Model.Hooks(hookKind).FunctionName & "' wins")
                Return
            End If
            ctx.Model.Hooks(hookKind) = New CliHookModel With {
                .Kind = hookKind,
                .FunctionName = defn.Name,
                .ReturnsUnit = String.Equals(returnKind, "Unit", StringComparison.Ordinal)
            }
        End Sub

        Private Shared Function ReadMetaString(ctx As Context, annotations As IEnumerable(Of AnnotationNode), name As String, fileName As String) As String
            Dim ann = FindAnnotation(annotations, name)
            If ann Is Nothing Then Return String.Empty
            If CountAnnotations(annotations, name) > 1 Then
                AddError(ctx, fileName, ann.Span, "duplicate [@" & name & "] annotation; only the first is used")
            End If
            If ann.Arguments.Count = 0 OrElse Not (TypeOf ann.Arguments(0) Is String) Then
                AddError(ctx, fileName, ann.Span, "[@" & name & "] requires a non-empty string argument")
                Return String.Empty
            End If
            Return DirectCast(ann.Arguments(0), String)
        End Function

        Private Shared Sub ProcessCommand(ctx As Context, defn As DefnDeclaration, exportAnn As AnnotationNode, fileName As String)
            Dim commandName As String = Nothing
            If exportAnn.Arguments.Count = 0 Then
                commandName = "/" & defn.Name
            ElseIf TypeOf exportAnn.Arguments(0) Is String AndAlso
                   Not String.IsNullOrWhiteSpace(DirectCast(exportAnn.Arguments(0), String)) Then
                commandName = DirectCast(exportAnn.Arguments(0), String).Trim()
            Else
                AddError(ctx, fileName, exportAnn.Span, "[@export_api] requires a non-empty command-name string, e.g. [@export_api ""/greet""]")
                commandName = "/" & defn.Name
            End If
            If Not ctx.CommandNames.Add(commandName) Then
                AddError(ctx, fileName, exportAnn.Span, "duplicate CLI command name '" & commandName & "'")
                Return
            End If

            Dim returnKind = ClassifyReturnType(defn.ReturnType)
            If returnKind Is Nothing Then
                AddError(ctx, fileName, defn.ReturnType.Span, "CLI command '" & defn.Name & "' must return Int (process exit code) or Unit, found " & DescribeType(defn.ReturnType))
                returnKind = "Int"
            End If

            Dim cmd As New CliCommandModel With {
                .Name = commandName,
                .FunctionName = defn.Name,
                .Description = ReadMetaString(ctx, defn.Annotations, "description", fileName),
                .Example = ReadMetaString(ctx, defn.Annotations, "example", fileName),
                .Note = ReadMetaString(ctx, defn.Annotations, "note", fileName),
                .Usage = ReadMetaString(ctx, defn.Annotations, "usage", fileName),
                .ReturnsUnit = String.Equals(returnKind, "Unit", StringComparison.Ordinal)
            }

            For Each p In defn.Parameters
                cmd.Arguments.Add(BuildArgument(ctx, p, fileName))
            Next
            If String.IsNullOrWhiteSpace(cmd.Usage) Then cmd.Usage = DeriveUsage(cmd)
            ctx.Model.Commands.Add(cmd)
        End Sub

        Private Shared Function DescribeType(t As TypeNode) As String
            If t Is Nothing Then Return "<none>"
            If TypeOf t Is UnitTypeNode Then Return "()"
            Dim named = TryCast(t, NamedTypeNode)
            If named IsNot Nothing Then Return named.Name
            Dim app = TryCast(t, TypeApplicationNode)
            If app IsNot Nothing Then Return "(" & app.Name & " ...)"
            Return t.GetType().Name
        End Function

        Private Shared Function DeriveUsage(cmd As CliCommandModel) As String
            Dim sb As New StringBuilder(cmd.Name)
            For Each a In cmd.Arguments
                Dim tokenPart As String
                If String.Equals(a.Kind, "Bool", StringComparison.Ordinal) Then
                    tokenPart = a.Token
                Else
                    tokenPart = a.Token & " <" & Placeholder(a.Kind) & ">"
                End If
                If a.IsOptional Then
                    sb.Append(" [").Append(tokenPart).Append("]")
                Else
                    sb.Append(" ").Append(tokenPart)
                End If
            Next
            Return sb.ToString()
        End Function

        Private Shared Function Placeholder(kind As String) As String
            Select Case kind
                Case "Int" : Return "int"
                Case "F64" : Return "double"
                Case "Bool" : Return ""
                Case Else : Return "value"
            End Select
        End Function

        Private Shared Function BuildArgument(ctx As Context, p As ParameterNode, fileName As String) As CliArgumentModel
            Dim defaultToken = "--" & p.Name.Replace("_"c, "-"c)
            Dim token = defaultToken
            Dim description = String.Empty
            Dim defaultObj As Object = Nothing
            Dim hasDefaultArg As Boolean = False

            Dim argAnn = FindAnnotation(p.Annotations, "argument")
            Dim paramAnn = FindAnnotation(p.Annotations, "parameter")
            If CountAnnotations(p.Annotations, "argument") > 1 Then
                AddError(ctx, fileName, argAnn.Span, "multiple [@argument] annotations on parameter '" & p.Name & "'; keep a single annotation")
            End If
            If argAnn IsNot Nothing Then
                If argAnn.Arguments.Count = 0 OrElse Not (TypeOf argAnn.Arguments(0) Is String) OrElse
                   String.IsNullOrWhiteSpace(DirectCast(argAnn.Arguments(0), String)) Then
                    AddError(ctx, fileName, argAnn.Span, "[@argument] on parameter '" & p.Name & "' requires a non-empty CLI token string as first argument",
                             "example: ([@argument ""--name"" ""Who to greet.""] name Str)")
                Else
                    token = DirectCast(argAnn.Arguments(0), String).Trim()
                End If
                If argAnn.Arguments.Count >= 2 Then
                    If TypeOf argAnn.Arguments(1) Is String Then
                        description = DirectCast(argAnn.Arguments(1), String)
                    Else
                        AddError(ctx, fileName, argAnn.Span, "[@argument] second argument (description) must be a string")
                    End If
                End If
                If argAnn.Arguments.Count >= 3 Then
                    defaultObj = argAnn.Arguments(2)
                    hasDefaultArg = True
                End If
                If argAnn.Arguments.Count > 3 Then
                    AddError(ctx, fileName, argAnn.Span, "[@argument] accepts at most three arguments: token, description, default literal")
                End If
            ElseIf paramAnn IsNot Nothing Then
                If paramAnn.Arguments.Count >= 1 AndAlso TypeOf paramAnn.Arguments(0) Is String AndAlso
                   Not String.IsNullOrWhiteSpace(DirectCast(paramAnn.Arguments(0), String)) Then
                    token = DirectCast(paramAnn.Arguments(0), String).Trim()
                Else
                    AddError(ctx, fileName, paramAnn.Span, "[@parameter] on parameter '" & p.Name & "' requires a non-empty alias string")
                End If
            End If

            Dim kind As String = Nothing
            Dim isOpt As Boolean = False
            If Not ClassifyParamType(p.TypeAnnotation, kind, isOpt) Then
                AddError(ctx, fileName, p.Span,
                         "unsupported CLI parameter type for '" & p.Name & "': " & DescribeType(p.TypeAnnotation),
                         "supported v2 CLI parameter types: Str, Int, F64, Bool, (Opt Str), (Opt Int), (Opt F64), (Opt Bool)")
                kind = "Str"
                isOpt = False
            End If

            Dim model As New CliArgumentModel With {
                .ParameterName = p.Name,
                .Token = token,
                .Kind = kind,
                .IsOpt = isOpt,
                .Description = description
            }

            If isOpt Then
                If hasDefaultArg Then
                    AddError(ctx, fileName, p.Span, "default literal is not allowed for (Opt " & kind & ") parameter '" & p.Name & "'; (Opt T) defaults to None")
                End If
                model.IsOptional = True
                model.Required = False
            ElseIf String.Equals(kind, "Bool", StringComparison.Ordinal) Then
                model.IsOptional = True
                model.Required = False
                model.HasDefault = True
                If hasDefaultArg Then
                    If TypeOf defaultObj Is Boolean Then
                        model.DefaultLiteral = If(DirectCast(defaultObj, Boolean), "true", "false")
                        model.DefaultText = model.DefaultLiteral
                    Else
                        AddError(ctx, fileName, p.Span, "default literal for Bool parameter '" & p.Name & "' must be true or false")
                        model.DefaultLiteral = "false"
                        model.DefaultText = "false"
                    End If
                Else
                    model.DefaultLiteral = "false"
                    model.DefaultText = "false"
                End If
            ElseIf hasDefaultArg Then
                Dim lit As String = Nothing
                Dim txt As String = Nothing
                If FormatDefaultLiteral(kind, defaultObj, lit, txt) Then
                    model.IsOptional = True
                    model.Required = False
                    model.HasDefault = True
                    model.DefaultLiteral = lit
                    model.DefaultText = txt
                Else
                    AddError(ctx, fileName, p.Span, "invalid default literal for " & kind & " parameter '" & p.Name & "'")
                    model.IsOptional = True
                    model.Required = False
                    model.HasDefault = True
                    model.DefaultLiteral = FallbackLiteral(kind)
                    model.DefaultText = String.Empty
                End If
            Else
                model.Required = True
                model.IsOptional = False
            End If
            Return model
        End Function

        Private Shared Function FallbackLiteral(kind As String) As String
            Select Case kind
                Case "Int" : Return "0"
                Case "F64" : Return "0.0"
                Case "Bool" : Return "false"
                Case Else : Return """"""""
            End Select
        End Function

        Private Shared Function FormatDefaultLiteral(kind As String, raw As Object, ByRef literal As String, ByRef text As String) As Boolean
            literal = Nothing
            text = Nothing
            If raw Is Nothing Then Return False
            Select Case kind
                Case "Str"
                    If TypeOf raw Is String Then
                        text = DirectCast(raw, String)
                        literal = AxiomQuote(text)
                        Return True
                    End If
                    Return False
                Case "Int"
                    If TypeOf raw Is BigInteger Then
                        Dim v = DirectCast(raw, BigInteger)
                        literal = v.ToString(CultureInfo.InvariantCulture)
                        text = literal
                        Return True
                    End If
                    Return False
                Case "F64"
                    Dim d As Double
                    If TypeOf raw Is Double Then
                        d = DirectCast(raw, Double)
                    ElseIf TypeOf raw Is BigInteger Then
                        d = CDbl(DirectCast(raw, BigInteger))
                    Else
                        Return False
                    End If
                    If Double.IsNaN(d) OrElse Double.IsInfinity(d) Then Return False
                    literal = FormatFloatLiteral(d)
                    text = d.ToString("R", CultureInfo.InvariantCulture)
                    Return True
                Case "Bool"
                    If TypeOf raw Is Boolean Then
                        literal = If(DirectCast(raw, Boolean), "true", "false")
                        text = literal
                        Return True
                    End If
                    Return False
            End Select
            Return False
        End Function

        ''' <summary>Quote text as an AXIOM string literal (only escapes supported by AxiomLexer).</summary>
        Friend Shared Function AxiomQuote(text As String) As String
            If text Is Nothing Then Return """"""""
            Dim sb As New StringBuilder(text.Length + 2)
            sb.Append(""""c)
            For Each ch In text
                Select Case ch
                    Case "\"c
                        sb.Append("\\")
                    Case """"c
                        sb.Append("\""")
                    Case ChrW(10)
                        sb.Append("\n")
                    Case ChrW(13)
                        sb.Append("\r")
                    Case ChrW(9)
                        sb.Append("\t")
                    Case Else
                        Dim code = AscW(ch)
                        If code < 32 Then
                            sb.Append("\u{").Append(code.ToString("X", CultureInfo.InvariantCulture)).Append("}")
                        Else
                            sb.Append(ch)
                        End If
                End Select
            Next
            sb.Append(""""c)
            Return sb.ToString()
        End Function

        Friend Shared Function FormatFloatLiteral(d As Double) As String
            Dim s = d.ToString("R", CultureInfo.InvariantCulture)
            Dim e = s.IndexOfAny(New Char() {"E"c, "e"c})
            If e >= 0 Then
                Dim mantissa = s.Substring(0, e)
                Dim tail = s.Substring(e)
                If mantissa.IndexOf("."c) < 0 Then mantissa &= ".0"
                Return mantissa & tail
            End If
            If s.IndexOf("."c) < 0 Then s &= ".0"
            Return s
        End Function
    End Class

    ''' <summary>
    ''' Generates the AXIOM v2 CLI runner source for an annotated container. The generated
    ''' main reads OS arguments with command_line_args, parses with Axiom.BCL.CommandLine,
    ''' binds typed parameters for each [@export_api] command, dispatches built-in help/man
    ''' commands and wires [@execute_*] hooks.
    ''' </summary>
    Public NotInheritable Class CliRunner

        Public Shared Function Generate(model As CliModel) As String
            If model Is Nothing Then Throw New ArgumentNullException(NameOf(model))
            If model.Commands.Count = 0 Then Throw New InvalidOperationException("the CLI model contains no [@export_api] commands")
            Dim sb As New StringBuilder()
            sb.AppendLine("; Auto-generated by axc cli from [@cli] / [@export_api] / [@argument] annotations.")
            sb.AppendLine("; Do not edit manually; edit the annotated AXIOM sources and re-run `axc cli`.")
            sb.AppendLine()
            sb.AppendLine("(use io [println write_file])")
            sb.AppendLine("(use str [join])")
            sb.AppendLine()
            sb.AppendLine("(def __axc_cli_program Str " & Q(model.ToolName) & ")")
            sb.AppendLine("(def __axc_cli_description Str " & Q(model.Description) & ")")
            sb.AppendLine()
            For i = 0 To model.Commands.Count - 1
                AppendCommandHelp(sb, model, i)
            Next
            AppendHelpFor(sb, model)
            AppendHasCommand(sb, model)
            AppendHelpSummary(sb, model)
            AppendManual(sb, model)
            AppendDispatch(sb, model)
            AppendHandlers(sb, model)
            AppendMain(sb)
            Return sb.ToString()
        End Function

        Private Shared Function Q(text As String) As String
            Return CliModelBuilder.AxiomQuote(If(text, String.Empty))
        End Function

        Private Shared Function StringVec(items As IEnumerable(Of String)) As String
            Return "[" & String.Join(" ", items.Select(Function(x) Q(x))) & "]"
        End Function

        Private Shared Function BoolVec(items As IEnumerable(Of Boolean)) As String
            Return "[" & String.Join(" ", items.Select(Function(x) If(x, "true", "false"))) & "]"
        End Function

        Private Shared Sub AppendCommandHelp(sb As StringBuilder, model As CliModel, index As Integer)
            Dim cmd = model.Commands(index)
            Dim tokens = cmd.Arguments.Select(Function(a) a.Token).ToList()
            Dim kinds = cmd.Arguments.Select(Function(a) a.Kind).ToList()
            Dim opts = cmd.Arguments.Select(Function(a) a.IsOptional).ToList()
            Dim defaults = cmd.Arguments.Select(Function(a) a.DefaultText).ToList()
            Dim descs = cmd.Arguments.Select(Function(a) a.Description).ToList()
            sb.AppendLine("(defn __axc_cli_help_" & index.ToString(CultureInfo.InvariantCulture) & " -> Str")
            sb.AppendLine("  (cli_help_command __axc_cli_program " & Q(cmd.Name) & " " & Q(cmd.Description) & " " &
                          Q(cmd.Usage) & " " & Q(cmd.Example) & " " & Q(cmd.Note))
            sb.AppendLine("    (cli_help_arguments " & StringVec(tokens) & " " & StringVec(kinds) & " " &
                          BoolVec(opts) & " " & StringVec(defaults) & " " & StringVec(descs) & ")))")
            sb.AppendLine()
        End Sub

        Private Shared Sub AppendHelpFor(sb As StringBuilder, model As CliModel)
            sb.AppendLine("(defn __axc_cli_help_for (name Str) -> Str")
            sb.AppendLine("  (cond")
            For i = 0 To model.Commands.Count - 1
                sb.AppendLine("    ((cli_text_equals name " & Q(model.Commands(i).Name) & ") (__axc_cli_help_" & i.ToString(CultureInfo.InvariantCulture) & "))")
            Next
            sb.AppendLine("    (else """")))")
            sb.AppendLine()
        End Sub

        Private Shared Sub AppendHasCommand(sb As StringBuilder, model As CliModel)
            sb.AppendLine("(defn __axc_cli_has_command (name Str) -> Bool")
            sb.AppendLine("  (cond")
            For i = 0 To model.Commands.Count - 1
                sb.AppendLine("    ((cli_text_equals name " & Q(model.Commands(i).Name) & ") true)")
            Next
            sb.AppendLine("    (else false)))")
            sb.AppendLine()
        End Sub

        Private Shared Function NamesVec(model As CliModel) As String
            Return StringVec(model.Commands.Select(Function(c) c.Name))
        End Function

        Private Shared Function SummariesVec(model As CliModel) As String
            Return StringVec(model.Commands.Select(Function(c) c.Description))
        End Function

        Private Shared Sub AppendHelpSummary(sb As StringBuilder, model As CliModel)
            sb.AppendLine("(defn __axc_cli_help_summary -> Str")
            sb.AppendLine("  (cli_help_summary __axc_cli_program __axc_cli_description")
            sb.AppendLine("    " & NamesVec(model))
            sb.AppendLine("    " & SummariesVec(model) & "))")
            sb.AppendLine()
        End Sub

        Private Shared Sub AppendManual(sb As StringBuilder, model As CliModel)
            Dim helps As New List(Of String)()
            For i = 0 To model.Commands.Count - 1
                helps.Add("(__axc_cli_help_" & i.ToString(CultureInfo.InvariantCulture) & ")")
            Next
            sb.AppendLine("(defn __axc_cli_manual -> Str")
            sb.AppendLine("  (cli_help_manual __axc_cli_program __axc_cli_description")
            sb.AppendLine("    " & NamesVec(model))
            sb.AppendLine("    " & SummariesVec(model))
            sb.AppendLine("    [" & String.Join(" ", helps) & "]))")
            sb.AppendLine()
        End Sub

        Private Shared Function SuggestExpr(model As CliModel, varName As String) As String
            Return "(cli_help_suggest " & varName & " " & NamesVec(model) & " " & SummariesVec(model) & ")"
        End Function

        Private Shared Function ArgExpr(arg As CliArgumentModel) As String
            Dim tok = "cli " & Q(arg.Token)
            Select Case arg.Kind
                Case "Str"
                    If arg.IsOpt Then Return "(cli_opt_str " & tok & ")"
                    If arg.IsOptional AndAlso arg.HasDefault Then Return "(cli_bind_str_or " & tok & " " & arg.DefaultLiteral & ")"
                    Return "(cli_bind_str " & tok & ")"
                Case "Int"
                    If arg.IsOpt Then Return "(cli_opt_int " & tok & ")"
                    If arg.IsOptional AndAlso arg.HasDefault Then Return "(cli_bind_int_or " & tok & " " & arg.DefaultLiteral & ")"
                    Return "(cli_bind_int " & tok & ")"
                Case "F64"
                    If arg.IsOpt Then Return "(cli_opt_f64 " & tok & ")"
                    If arg.IsOptional AndAlso arg.HasDefault Then Return "(cli_bind_f64_or " & tok & " " & arg.DefaultLiteral & ")"
                    Return "(cli_bind_f64 " & tok & ")"
                Case "Bool"
                    If arg.IsOpt Then Return "(cli_opt_bool " & tok & ")"
                    Dim dflt = If(arg.HasDefault AndAlso Not String.IsNullOrEmpty(arg.DefaultLiteral), arg.DefaultLiteral, "false")
                    Return "(cli_bind_bool " & tok & " " & dflt & ")"
                Case Else
                    Return "(cli_bind_str " & tok & ")"
            End Select
        End Function

        Private Shared Function HookCall(hook As CliHookModel, Optional argExpr As String = Nothing) As String
            Dim invokeText = If(argExpr Is Nothing, "(" & hook.FunctionName & ")", "(" & hook.FunctionName & " " & argExpr & ")")
            If hook.ReturnsUnit Then Return "(let () " & invokeText & " 0)"
            Return invokeText
        End Function

        Private Shared Sub AppendDispatch(sb As StringBuilder, model As CliModel)
            sb.AppendLine("(defn __axc_cli_dispatch (cli (Map Str Str)) -> Int")
            sb.AppendLine("  (cond")
            For Each cmd In model.Commands
                Dim argsExpr = String.Join(" ", cmd.Arguments.Select(Function(a) ArgExpr(a)))
                Dim invokeText = "(" & cmd.FunctionName & If(argsExpr.Length > 0, " " & argsExpr, "") & ")"
                Dim body = If(cmd.ReturnsUnit, "(let () " & invokeText & " 0)", invokeText)
                sb.AppendLine("    ((cli_command_is cli " & Q(cmd.Name) & ")")
                sb.AppendLine("      " & body & ")")
            Next
            sb.AppendLine("    ((cli_is_help_command cli) (__axc_cli_handle_help cli))")
            sb.AppendLine("    ((cli_command_is cli ""man"") (__axc_cli_handle_man cli))")
            sb.AppendLine("    ((cli_is_double_query_command cli) (__axc_cli_handle_double_query cli))")
            sb.AppendLine("    (else (__axc_cli_handle_unknown cli))))")
            sb.AppendLine()
        End Sub

        Private Shared Sub AppendHandlers(sb As StringBuilder, model As CliModel)
            Dim emptyHook As CliHookModel = Nothing
            Dim fileHook As CliHookModel = Nothing
            Dim notFoundHook As CliHookModel = Nothing
            Dim queryHook As CliHookModel = Nothing
            model.Hooks.TryGetValue("empty", emptyHook)
            model.Hooks.TryGetValue("file", fileHook)
            model.Hooks.TryGetValue("not_found", notFoundHook)
            model.Hooks.TryGetValue("query", queryHook)

            ' handle_help
            Dim unknownHelp As String
            If queryHook IsNot Nothing Then
                unknownHelp = HookCall(queryHook, "param")
            Else
                unknownHelp = "(let () (println " & SuggestExpr(model, "param") & ") 0)"
            End If
            sb.AppendLine("(defn __axc_cli_handle_help (cli (Map Str Str)) -> Int")
            sb.AppendLine("  (let ((param (cli_first_param cli)))")
            sb.AppendLine("    (if (= param """")")
            sb.AppendLine("        (let () (println (__axc_cli_help_summary)) 0)")
            sb.AppendLine("        (if (__axc_cli_has_command param)")
            sb.AppendLine("            (let () (println (__axc_cli_help_for param)) 0)")
            sb.AppendLine("            " & unknownHelp & "))))")
            sb.AppendLine()

            ' handle_double_query
            sb.AppendLine("(defn __axc_cli_handle_double_query (cli (Map Str Str)) -> Int")
            sb.AppendLine("  (let ((term (cli_double_query_term cli)))")
            sb.AppendLine("    (if (__axc_cli_has_command term)")
            sb.AppendLine("        (let () (println (__axc_cli_help_for term)) 0)")
            sb.AppendLine("        (let () (println " & SuggestExpr(model, "term") & ") 0))))")
            sb.AppendLine()

            ' handle_man
            sb.AppendLine("(defn __axc_cli_handle_man (cli (Map Str Str)) -> Int")
            sb.AppendLine("  (let ((doc (__axc_cli_manual)))")
            sb.AppendLine("    (if (cli_has_param cli ""--out"")")
            sb.AppendLine("        (let ((path (cli_bind_str cli ""--out"")))")
            sb.AppendLine("          (write_file path doc)")
            sb.AppendLine("          (println (append ""Manual saved: "" path))")
            sb.AppendLine("          0)")
            sb.AppendLine("        (let () (println doc) 0))))")
            sb.AppendLine()

            ' handle_unknown
            Dim fallback As String
            If notFoundHook IsNot Nothing Then
                fallback = HookCall(notFoundHook, "cmd")
            Else
                fallback = "(let () (println " & SuggestExpr(model, "cmd") & ") 0)"
            End If
            sb.AppendLine("(defn __axc_cli_handle_unknown (cli (Map Str Str)) -> Int")
            sb.AppendLine("  (let ((cmd (cli_name cli)))")
            If fileHook IsNot Nothing Then
                sb.AppendLine("    (if (cli_is_possible_file cmd)")
                sb.AppendLine("        " & HookCall(fileHook, "cmd"))
                sb.AppendLine("        " & fallback & ")))")
            Else
                sb.AppendLine("    " & fallback & "))")
            End If
            sb.AppendLine()

            ' handle_empty
            Dim emptyBody As String
            If emptyHook IsNot Nothing Then
                emptyBody = HookCall(emptyHook)
            Else
                emptyBody = "(let () (println (__axc_cli_help_summary)) 0)"
            End If
            sb.AppendLine("(defn __axc_cli_handle_empty -> Int")
            sb.AppendLine("  " & emptyBody & ")")
            sb.AppendLine()
        End Sub

        Private Shared Sub AppendMain(sb As StringBuilder)
            sb.AppendLine("(defn main -> Int")
            sb.AppendLine("  (let ((argv (command_line_args)))")
            sb.AppendLine("    (if (= (len argv) 0)")
            sb.AppendLine("        (let ()")
            sb.AppendLine("          (cli_set_current (cli_parse_string """"))")
            sb.AppendLine("          (__axc_cli_handle_empty))")
            sb.AppendLine("        (let ((cli (cli_parse_argv argv)))")
            sb.AppendLine("          (cli_set_current cli)")
            sb.AppendLine("          (__axc_cli_dispatch cli)))))")
        End Sub

    End Class

End Namespace
