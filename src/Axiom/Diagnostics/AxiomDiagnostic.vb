Imports System.Globalization
Imports System.Text

Namespace Diagnostics

    Public NotInheritable Class AxiomDiagnostic
        Public ReadOnly Property FileName As String
        Public ReadOnly Property Span As SourceSpan
        Public ReadOnly Property Code As String
        Public ReadOnly Property Severity As String
        Public ReadOnly Property Message As String
        Public ReadOnly Property Hint As String

        Public ReadOnly Property Line As Integer
            Get
                Return Span.Start.Line
            End Get
        End Property

        Public ReadOnly Property Column As Integer
            Get
                Return Span.Start.Column
            End Get
        End Property

        Public ReadOnly Property EndLine As Integer
            Get
                Return Span.EndPosition.Line
            End Get
        End Property

        Public ReadOnly Property EndColumn As Integer
            Get
                Return Span.EndPosition.Column
            End Get
        End Property

        Public Sub New(fileName As String, code As String, severity As String, span As SourceSpan, message As String, Optional hint As String = Nothing)
            Me.FileName = fileName
            Me.Code = code
            Me.Severity = severity
            Me.Span = span
            Me.Message = message
            Me.Hint = hint
        End Sub

        Public Overrides Function ToString() As String
            Dim text As String = String.Format(CultureInfo.InvariantCulture, "{0}({1},{2}): {3} {4}: {5}", FileName, Line, Column, Severity, Code, Message)
            If Not String.IsNullOrEmpty(Hint) Then
                text &= " (" & Hint & ")"
            End If
            Return text
        End Function
    End Class

End Namespace
