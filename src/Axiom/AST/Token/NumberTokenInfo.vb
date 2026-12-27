Imports System.Numerics
Imports System.Runtime.CompilerServices

Namespace Syntax

    Public NotInheritable Class NumberTokenInfo
        Public ReadOnly Property RawText As String
        Public ReadOnly Property IsDecimal As Boolean
        Public ReadOnly Property Base As Integer
        Public ReadOnly Property Suffix As String
        Public ReadOnly Property Negative As Boolean
        Public ReadOnly Property HasIntegerValue As Boolean
        Public ReadOnly Property IntegerValue As BigInteger
        Public ReadOnly Property HasFloatValue As Boolean
        Public ReadOnly Property FloatValue As Double

        Public Sub New(rawText As String,
                       isDecimal As Boolean,
                       numberBase As Integer,
                       suffix As String,
                       negative As Boolean,
                       hasIntegerValue As Boolean,
                       integerValue As BigInteger,
                       hasFloatValue As Boolean,
                       floatValue As Double)
            Me.RawText = rawText
            Me.IsDecimal = isDecimal
            Me.Base = numberBase
            Me.Suffix = suffix
            Me.Negative = negative
            Me.HasIntegerValue = hasIntegerValue
            Me.IntegerValue = integerValue
            Me.HasFloatValue = hasFloatValue
            Me.FloatValue = floatValue
        End Sub

        <MethodImpl(MethodImplOptions.AggressiveInlining)>
        Public Overrides Function ToString() As String
            Return RawText
        End Function
    End Class
End Namespace