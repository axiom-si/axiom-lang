Imports System.Reflection
Imports Axiom.Syntax

Namespace CodeGen.Annotations

    Friend Module AstTraversal

        Private ReadOnly ChildProperties As New Dictionary(Of Type, List(Of PropertyInfo))()

        Public Sub ForEachChildExpr(node As AstNode, action As Action(Of ExprNode))
            If node Is Nothing OrElse action Is Nothing Then Return
            Dim props = GetChildProperties(node.GetType())
            For Each prop In props
                Dim value As Object = Nothing
                Try
                    value = prop.GetValue(node, Nothing)
                Catch
                    Continue For
                End Try
                VisitValue(value, action)
            Next
        End Sub

        Private Sub VisitValue(value As Object, action As Action(Of ExprNode))
            If value Is Nothing Then Return
            Dim expr = TryCast(value, ExprNode)
            If expr IsNot Nothing Then
                action(expr)
                Return
            End If
            If TypeOf value Is AstNode Then
                ForEachChildExpr(DirectCast(value, AstNode), action)
                Return
            End If
            Dim list = TryCast(value, IList)
            If list IsNot Nothing Then
                For Each item In list
                    VisitValue(item, action)
                Next
            End If
        End Sub

        Private Function GetChildProperties(type As Type) As List(Of PropertyInfo)
            Dim cached As List(Of PropertyInfo) = Nothing
            If ChildProperties.TryGetValue(type, cached) Then Return cached
            cached = New List(Of PropertyInfo)()
            For Each p In type.GetProperties(BindingFlags.Public Or BindingFlags.Instance)
                If p.GetIndexParameters().Length <> 0 OrElse Not p.CanRead Then Continue For
                If String.Equals(p.Name, "Span", StringComparison.Ordinal) Then Continue For
                Dim pt = p.PropertyType
                If GetType(ExprNode).IsAssignableFrom(pt) OrElse GetType(AstNode).IsAssignableFrom(pt) OrElse
                   GetType(IList).IsAssignableFrom(pt) Then
                    cached.Add(p)
                End If
            Next
            ChildProperties(type) = cached
            Return cached
        End Function
    End Module

End Namespace