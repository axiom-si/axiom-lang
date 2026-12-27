Imports System.Globalization

Namespace Diagnostics

    ''' <summary>A position in source text. Lines and columns are 1-based; columns are exclusive end columns in spans.</summary>
    Public Structure SourcePosition
        Implements IEquatable(Of SourcePosition)

        Public ReadOnly Line As Integer
        Public ReadOnly Column As Integer
        Public ReadOnly Offset As Integer

        Public Sub New(line As Integer, column As Integer, offset As Integer)
            Me.Line = line
            Me.Column = column
            Me.Offset = offset
        End Sub

        Public Overloads Function Equals(other As SourcePosition) As Boolean Implements IEquatable(Of SourcePosition).Equals
            Return Line = other.Line AndAlso Column = other.Column AndAlso Offset = other.Offset
        End Function

        Public Overrides Function Equals(obj As Object) As Boolean
            Return TypeOf obj Is SourcePosition AndAlso Equals(DirectCast(obj, SourcePosition))
        End Function

        Public Overrides Function GetHashCode() As Integer
            Return HashCode.Combine(Line, Column, Offset)
        End Function

        Public Overrides Function ToString() As String
            Return String.Format(CultureInfo.InvariantCulture, "{0}:{1}", Line, Column)
        End Function
    End Structure
End Namespace