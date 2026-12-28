Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen.LlvmIRGenerator

    Friend MustInherit Class IRGenerator

        Protected _module As IRModule
        Protected _globals As New Dictionary(Of String, GlobalBinding)(StringComparer.Ordinal)
        Protected _moduleName As String

        Protected Friend ReadOnly _exprTypes As New Dictionary(Of ExprNode, AxType)()

        Friend Function TypeOfExpr(expr As ExprNode) As AxType
            Dim t As AxType = Nothing
            If _exprTypes.TryGetValue(expr, t) Then Return t
            Throw New InvalidOperationException("internal error: expression has no inferred type: " & expr.GetType().Name)
        End Function

        Friend Function EvalArgs(ctx As FunctionContext, callExpr As CallExprNode) As List(Of IRValue)
            Return EvalArgs(ctx, CType(callExpr.Arguments, IEnumerable(Of ExprNode)))
        End Function

        Friend Function EvalArgs(ctx As FunctionContext, argNodes As IEnumerable(Of ExprNode)) As List(Of IRValue)
            Dim values As New List(Of IRValue)()
            For Each arg In argNodes
                Dim v = EmitExpr(ctx, arg)
                If v Is Nothing Then
                    Fail(arg.Span, DiagnosticCodes.IRTypeMismatch, "argument expression produced no value", "Unit values cannot be passed as arguments")
                End If
                values.Add(v)
            Next
            Return values
        End Function

        Friend Function CallRuntime(ctx As FunctionContext, name As String, returnType As IRType, ParamArray args As IRValue()) As IRRegister
            Dim ptypes = args.Select(Function(a) a.Type).ToArray()
            Dim callee = DeclareRuntime(name, returnType, ptypes)
            Return EmitCall(ctx, returnType, callee, args)
        End Function

        Friend Sub CallRuntimeVoid(ctx As FunctionContext, name As String, ParamArray args As IRValue())
            Dim ptypes = args.Select(Function(a) a.Type).ToArray()
            Dim callee = DeclareRuntime(name, IRType.Void, ptypes)
            EmitCall(ctx, IRType.Void, callee, args)
        End Sub

        ' -----------------------------------------------------------------
        ' Runtime function declaration / call helpers
        ' -----------------------------------------------------------------

        Friend Function DeclareRuntime(name As String, returnType As IRType, ParamArray parameterTypes As IRType()) As IRGlobalRef
            If _module.GetFunction(name) Is Nothing Then
                _module.DeclareFunction(name, returnType, parameterTypes)
            End If
            Return New IRGlobalRef(name, IRType.Ptr)
        End Function

        Private Function EmitCall(ctx As FunctionContext, returnType As IRType, callee As IRValue, args As IEnumerable(Of IRValue)) As IRRegister
            Dim result As IRRegister = Nothing
            If returnType.Kind <> IRTypeKind.Void Then
                result = NewRegister(ctx, returnType, "call")
            End If
            Dim inst As New IRCallInstruction(returnType, callee, args) With {.Result = result}
            ctx.CurrentBlock.Add(inst)
            Return result
        End Function
    End Class
End Namespace