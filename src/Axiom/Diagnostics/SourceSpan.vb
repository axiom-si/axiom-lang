Imports System.Globalization

Namespace Diagnostics

    ''' <summary>A half-open source span [Start, End).</summary>
    Public Structure SourceSpan
        Implements IEquatable(Of SourceSpan)

        Public ReadOnly Start As SourcePosition
        Public ReadOnly EndPosition As SourcePosition

        Public Sub New(startPos As SourcePosition, endPos As SourcePosition)
            Me.Start = startPos
            Me.EndPosition = endPos
        End Sub

        Public ReadOnly Property IsEmpty As Boolean
            Get
                Return Start.Offset >= EndPosition.Offset
            End Get
        End Property

        Public Shared Function Between(first As SourceSpan, last As SourceSpan) As SourceSpan
            Return New SourceSpan(first.Start, last.EndPosition)
        End Function

        Public Shared Function FromPosition(pos As SourcePosition) As SourceSpan
            Return New SourceSpan(pos, pos)
        End Function

        Public Overloads Function Equals(other As SourceSpan) As Boolean Implements IEquatable(Of SourceSpan).Equals
            Return Start.Equals(other.Start) AndAlso EndPosition.Equals(other.EndPosition)
        End Function

        Public Overrides Function Equals(obj As Object) As Boolean
            Return TypeOf obj Is SourceSpan AndAlso Equals(DirectCast(obj, SourceSpan))
        End Function

        Public Overrides Function GetHashCode() As Integer
            Return HashCode.Combine(Start, EndPosition)
        End Function

        Public Overrides Function ToString() As String
            Return String.Format(CultureInfo.InvariantCulture, "{0}-{1}", Start, EndPosition)
        End Function
    End Structure
End Namespace