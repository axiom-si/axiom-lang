Imports System.Reflection
Imports Axiom.Syntax

Namespace CodeGen.Annotations

    ''' <summary>A single [@name ...] annotation discovered on a symbol object.</summary>
    Public NotInheritable Class AnnotationRecord
        Public Property Name As String = String.Empty
        Public Property TargetKind As String = String.Empty
        Public Property TargetName As String = String.Empty
        Public Property ParentName As String = String.Empty
        Public Property Arguments As List(Of Object) = New List(Of Object)()
        Public Property SourceFile As String = String.Empty
        Public Property Line As Integer = -1
        Public Property Column As Integer = -1
        Public Property ExpressionText As String = String.Empty
        Public Property ParamCount As Integer = -1
        Public Property ReturnType As String = String.Empty
    End Class

End Namespace
