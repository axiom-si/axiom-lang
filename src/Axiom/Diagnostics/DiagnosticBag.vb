Imports System.Globalization
Imports System.Text

Namespace Diagnostics

    Public NotInheritable Class DiagnosticBag
        Private ReadOnly _items As New List(Of AxiomDiagnostic)()
        Private ReadOnly _fileName As String

        Public Sub New(fileName As String)
            _fileName = If(fileName, "<memory>")
        End Sub

        Public ReadOnly Property FileName As String
            Get
                Return _fileName
            End Get
        End Property

        Public ReadOnly Property Items As IReadOnlyList(Of AxiomDiagnostic)
            Get
                Return _items
            End Get
        End Property

        Public ReadOnly Property HasErrors As Boolean
            Get
                For Each item In _items
                    If String.Equals(item.Severity, "error", StringComparison.OrdinalIgnoreCase) Then
                        Return True
                    End If
                Next
                Return False
            End Get
        End Property

        Public Sub AddError(code As String, span As SourceSpan, message As String, Optional hint As String = Nothing)
            _items.Add(New AxiomDiagnostic(_fileName, code, "error", span, message, hint))
        End Sub

        Public Sub AddWarning(code As String, span As SourceSpan, message As String, Optional hint As String = Nothing)
            _items.Add(New AxiomDiagnostic(_fileName, code, "warning", span, message, hint))
        End Sub

        Public Function ToJson() As String
            Return ToJson(Not HasErrors)
        End Function

        Public Function ToJson(ok As Boolean) As String
            Dim sb As New StringBuilder()
            sb.Append("{""ok"":")
            sb.Append(If(ok, "true", "false"))
            sb.Append(",""diags"":[")
            For i As Integer = 0 To _items.Count - 1
                If i > 0 Then sb.Append(",")
                sb.Append(DiagnosticJson(_items(i)))
            Next
            sb.Append("]}")
            Return sb.ToString()
        End Function

        Public Shared Function DiagnosticJson(d As AxiomDiagnostic) As String
            Dim sb As New StringBuilder()
            sb.Append("{")
            sb.Append("""file"":").Append(JsonString(d.FileName)).Append(",")
            sb.Append("""line"":").Append(d.Line.ToString(CultureInfo.InvariantCulture)).Append(",")
            sb.Append("""col"":").Append(d.Column.ToString(CultureInfo.InvariantCulture)).Append(",")
            sb.Append("""end_line"":").Append(d.EndLine.ToString(CultureInfo.InvariantCulture)).Append(",")
            sb.Append("""end_col"":").Append(d.EndColumn.ToString(CultureInfo.InvariantCulture)).Append(",")
            sb.Append("""code"":").Append(JsonString(d.Code)).Append(",")
            sb.Append("""severity"":").Append(JsonString(d.Severity)).Append(",")
            sb.Append("""msg"":").Append(JsonString(d.Message))
            If Not String.IsNullOrEmpty(d.Hint) Then
                sb.Append(",""hint"":").Append(JsonString(d.Hint))
            End If
            sb.Append("}")
            Return sb.ToString()
        End Function

        Private Shared Function JsonString(value As String) As String
            If value Is Nothing Then Return "null"
            Dim sb As New StringBuilder(value.Length + 2)
            sb.Append(""""c)
            For Each ch In value
                Select Case ch
                    Case """"c
                        sb.Append("\"c).Append(""""c)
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
    End Class

End Namespace