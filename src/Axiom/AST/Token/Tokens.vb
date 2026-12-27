Imports System.Globalization
Imports System.Runtime.CompilerServices
Imports Axiom.Diagnostics

Namespace Syntax

    Public NotInheritable Class Token
        Public ReadOnly Property Kind As TokenKind
        Public ReadOnly Property Text As String
        Public ReadOnly Property Span As SourceSpan

        ' Number payload (when Kind = Number).
        Public ReadOnly Property Number As NumberTokenInfo

        ' String / char payload.
        Public ReadOnly Property StringValue As String
        Public ReadOnly Property CharValue As String
        Public ReadOnly Property CharCodePoint As Integer

        ' Qualified-name payload (when Kind = QualifiedName).
        Public ReadOnly Property ModuleName As String
        Public ReadOnly Property MemberName As String
        Public ReadOnly Property MemberKind As TokenKind

        Public Sub New(kind As TokenKind,
                       text As String,
                       span As SourceSpan,
                       Optional number As NumberTokenInfo = Nothing,
                       Optional stringValue As String = Nothing,
                       Optional charValue As String = Nothing,
                       Optional charCodePoint As Integer = -1,
                       Optional moduleName As String = Nothing,
                       Optional memberName As String = Nothing,
                       Optional memberKind As TokenKind = TokenKind.None)
            Me.Kind = kind
            Me.Text = If(text, String.Empty)
            Me.Span = span
            Me.Number = number
            Me.StringValue = stringValue
            Me.CharValue = charValue
            Me.CharCodePoint = charCodePoint
            Me.ModuleName = moduleName
            Me.MemberName = memberName
            Me.MemberKind = memberKind
        End Sub

        <MethodImpl(MethodImplOptions.AggressiveInlining)>
        Public Overrides Function ToString() As String
            Return String.Format(CultureInfo.InvariantCulture, "{0}({1}) @ {2}", Kind, Text, Span.Start)
        End Function
    End Class

End Namespace
