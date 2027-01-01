Imports System.Text
Imports Axiom.Syntax

Namespace CodeGen.Verification

    ''' <summary>
    ''' Source-level instrumentation for [@invariant] and [@shape] annotations.
    ''' Produces instrumented source texts where annotated function bodies are wrapped
    ''' with runtime checks that trap E2014 (invariant) or E2013 (shape) on violation.
    ''' </summary>
    Public NotInheritable Class InvariantInstrumenter

        Private NotInheritable Class TextEdit
            Public ReadOnly Start As Integer
            Public ReadOnly EndOffset As Integer
            Public ReadOnly Replacement As String

            Public Sub New(start As Integer, endOffset As Integer, replacement As String)
                Me.Start = start
                Me.EndOffset = endOffset
                Me.Replacement = replacement
            End Sub
        End Class

        Public Shared Function Instrument(units As IList(Of KeyValuePair(Of String, ProgramNode))) As List(Of KeyValuePair(Of String, String))
            Dim result As New List(Of KeyValuePair(Of String, String))()
            For Each unit In units
                If unit.Value Is Nothing Then Continue For
                Dim sourceText = If(unit.Value.SourceText, String.Empty)
                Dim edits As New List(Of TextEdit)()
                CollectEdits(unit.Value.Forms, sourceText, edits)
                If edits.Count = 0 Then
                    result.Add(New KeyValuePair(Of String, String)(unit.Key, sourceText))
                    Continue For
                End If
                edits.Sort(Function(a, b) b.Start.CompareTo(a.Start))
                Dim sb As New StringBuilder(sourceText)
                For Each edit In edits
                    sb.Remove(edit.Start, edit.EndOffset - edit.Start)
                    sb.Insert(edit.Start, edit.Replacement)
                Next
                result.Add(New KeyValuePair(Of String, String)(unit.Key, sb.ToString()))
            Next
            Return result
        End Function

        Private Shared Sub CollectEdits(forms As IEnumerable(Of AstNode), sourceText As String, edits As List(Of TextEdit))
            If forms Is Nothing Then Return
            For Each form In forms
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then
                    CollectDefnEdit(defn, sourceText, edits)
                    Continue For
                End If
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then CollectEdits(modDecl.Forms, sourceText, edits)
            Next
        End Sub

        Private Shared Sub CollectDefnEdit(defn As DefnDeclaration, sourceText As String, edits As List(Of TextEdit))
            Dim paramInvs As New List(Of String)()
            Dim defnInv As String = Nothing
            Dim shapeSpecs As New List(Of String)()

            For Each ann In defn.Annotations
                If String.Equals(ann.Name, "invariant", StringComparison.Ordinal) AndAlso
                   ann.Arguments.Count > 0 AndAlso TypeOf ann.Arguments(0) Is String Then
                    defnInv = DirectCast(ann.Arguments(0), String)
                ElseIf String.Equals(ann.Name, "shape", StringComparison.Ordinal) Then
                    For Each arg In ann.Arguments
                        If TypeOf arg Is String Then shapeSpecs.Add(DirectCast(arg, String))
                    Next
                End If
            Next
            For Each p In defn.Parameters
                For Each ann In p.Annotations
                    If String.Equals(ann.Name, "invariant", StringComparison.Ordinal) AndAlso
                       ann.Arguments.Count > 0 AndAlso TypeOf ann.Arguments(0) Is String Then
                        paramInvs.Add(DirectCast(ann.Arguments(0), String))
                    End If
                Next
            Next

            If paramInvs.Count = 0 AndAlso defnInv Is Nothing AndAlso shapeSpecs.Count = 0 Then Return
            If defn.Body.Count = 0 Then Return

            Dim bodyStart = defn.Body(0).Span.Start.Offset
            Dim bodyEnd = defn.Body(defn.Body.Count - 1).Span.EndPosition.Offset
            If bodyStart < 0 OrElse bodyEnd <= bodyStart OrElse bodyEnd > sourceText.Length Then Return
            Dim bodyText = sourceText.Substring(bodyStart, bodyEnd - bodyStart)

            Dim replacement = BuildWrapper(defn, paramInvs, shapeSpecs, defnInv, bodyText)
            edits.Add(New TextEdit(bodyStart, bodyEnd, replacement))
        End Sub

        Private Shared Function BuildWrapper(defn As DefnDeclaration, paramInvs As List(Of String),
                                             shapeSpecs As List(Of String), defnInv As String,
                                             bodyText As String) As String
            Dim inner = bodyText

            ' Layer 1 (innermost): bind result and check the defn-level invariant.
            If defnInv IsNot Nothing Then
                Dim check = "(when (not " & defnInv & ") (trap E2014 """ & EscapeStr(defn.Name) & """ """ & EscapeStr(defnInv) & """))"
                inner = "(let ((__axv_result (do " & inner & "))) " & check & " __axv_result)"
            End If

            ' Layer 2: shape contracts (dim bindings + rank/consistency checks).
            If shapeSpecs.Count > 0 Then
                Dim bindings As New List(Of String)()
                Dim checks As New List(Of String)()
                Dim boundDims As New HashSet(Of String)(StringComparer.Ordinal)
                For Each spec In shapeSpecs
                    ParseShapeSpec(spec, defn, bindings, checks, boundDims)
                Next
                If bindings.Count > 0 OrElse checks.Count > 0 Then
                    Dim doPart = "(do " & String.Join(" ", checks) & " " & inner & ")"
                    If bindings.Count > 0 Then
                        inner = "(let (" & String.Join(" ", bindings) & ") " & doPart & ")"
                    Else
                        inner = doPart
                    End If
                End If
            End If

            ' Layer 3 (outermost): parameter invariant checks (fire on entry).
            If paramInvs.Count > 0 Then
                Dim entryChecks As New List(Of String)()
                For Each inv In paramInvs
                    entryChecks.Add("(when (not " & inv & ") (trap E2014 """ & EscapeStr(defn.Name) & """ """ & EscapeStr(inv) & """))")
                Next
                inner = "(do " & String.Join(" ", entryChecks) & " " & inner & ")"
            End If

            Return inner
        End Function

        Private Shared Sub ParseShapeSpec(spec As String, defn As DefnDeclaration,
                                          bindings As List(Of String), checks As List(Of String),
                                          boundDims As HashSet(Of String))
            spec = If(spec, "").Trim()
            Dim bracketIdx = spec.IndexOf("[")
            If bracketIdx <= 0 Then Return
            Dim closeIdx = spec.LastIndexOf("]")
            If closeIdx <= bracketIdx Then Return
            Dim paramName = spec.Substring(0, bracketIdx).Trim()
            Dim dimText = spec.Substring(bracketIdx + 1, closeIdx - bracketIdx - 1)
            Dim dims = dimText.Split(New Char() {" "c, ","c}, StringSplitOptions.RemoveEmptyEntries)
            If dims.Length = 0 Then Return

            Dim paramType As String = Nothing
            For Each p In defn.Parameters
                If String.Equals(p.Name, paramName, StringComparison.Ordinal) Then
                    Dim named = TryCast(p.TypeAnnotation, NamedTypeNode)
                    If named IsNot Nothing Then paramType = named.Name
                    Exit For
                End If
            Next
            Dim shapeFn As String = Nothing
            If String.Equals(paramType, "F64Tensor", StringComparison.Ordinal) Then
                shapeFn = "tensor_f64_shape"
            ElseIf String.Equals(paramType, "F32Tensor", StringComparison.Ordinal) Then
                shapeFn = "tensor_f32_shape"
            ElseIf String.Equals(paramType, "F16Tensor", StringComparison.Ordinal) Then
                shapeFn = "tensor_f16_shape"
            End If
            If shapeFn Is Nothing Then Return

            Dim shapeVar = "__axv_shape_" & paramName
            bindings.Add("(" & shapeVar & " (" & shapeFn & " " & paramName & "))")
            checks.Add("(when (not (= (len " & shapeVar & ") " & dims.Length.ToString() & ")) (trap E2013 """ & EscapeStr(defn.Name) & ".shape." & paramName & """ (len " & shapeVar & ") " & dims.Length.ToString() & "))")

            For i As Integer = 0 To dims.Length - 1
                Dim d = dims(i).Trim()
                If d = "_" OrElse d.Length = 0 Then Continue For
                If IsNumericLiteral(d) Then
                    checks.Add("(when (not (= (at " & shapeVar & " " & i.ToString() & ") " & d & ")) (trap E2013 """ & EscapeStr(defn.Name) & ".shape." & paramName & """ (at " & shapeVar & " " & i.ToString() & ") " & d & "))")
                ElseIf IsValidIdentifier(d) Then
                    Dim sym = "__axv_dim_" & d
                    If boundDims.Contains(d) Then
                        checks.Add("(when (not (= (at " & shapeVar & " " & i.ToString() & ") " & sym & ")) (trap E2013 """ & EscapeStr(defn.Name) & ".shape." & paramName & """ (at " & shapeVar & " " & i.ToString() & ") " & sym & "))")
                    Else
                        bindings.Add("(" & sym & " (at " & shapeVar & " " & i.ToString() & "))")
                        boundDims.Add(d)
                    End If
                End If
            Next
        End Sub

        Private Shared Function IsNumericLiteral(s As String) As Boolean
            If String.IsNullOrEmpty(s) Then Return False
            For Each c In s
                If c < "0"c OrElse c > "9"c Then Return False
            Next
            Return True
        End Function

        Private Shared Function IsValidIdentifier(s As String) As Boolean
            If String.IsNullOrEmpty(s) Then Return False
            Dim first = s(0)
            If Not (Char.IsLower(first) OrElse first = "_"c) Then Return False
            For Each c In s
                If Not (Char.IsLetterOrDigit(c) OrElse c = "_"c OrElse c = "'"c) Then Return False
            Next
            Return True
        End Function

        Friend Shared Function EscapeStr(s As String) As String
            Return If(s, "").Replace("\", "\\").Replace("""", "\""").Replace(vbLf, "\n").Replace(vbCr, "\r").Replace(vbTab, "\t")
        End Function

    End Class

End Namespace
