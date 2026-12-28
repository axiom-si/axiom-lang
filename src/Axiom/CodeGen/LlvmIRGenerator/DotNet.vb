Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen.LlvmIRGenerator

    ''' <summary>
    ''' Internal compiler intrinsics for the optional .NET (CoreCLR) hosting bridge
    ''' (see src/DotNetHost). They follow the same pattern as the __cuda_* intrinsics:
    ''' only plain UTF-8 strings and 64-bit handles cross the runtime boundary.
    '''
    ''' __dotnet_probe()                                     -> Str   ("ok: ..." or "unavailable: ...")
    ''' __dotnet_error()                                     -> Str   (last hosting error)
    ''' __dotnet_start(runtimeConfigPath)                    -> Int   (0 = hosted runtime ready)
    ''' __dotnet_resolve(assemblyPath, typeName, methodName) -> Int   (managed function pointer, 0 = failure)
    ''' __dotnet_bind(handle) with an expected (-> ...) type -> bound AXIOM function value
    '''
    ''' Managed methods resolved by __dotnet_resolve must be public static methods marked
    ''' [UnmanagedCallersOnly] using the AXIOM closure word ABI:
    ''' int64_t method(void* closure, int64_t word0, int64_t word1, ...).
    ''' </summary>
    Partial Friend Class DotNet : Inherits IRGenerator

        Friend Function TryInferDotNetCall(name As String, expr As CallExprNode, scope As InferScope, ByRef result As AxType) As Boolean
            Select Case name
                Case "__dotnet_probe", "__dotnet_error"
                    RequireStdArgCount(name, expr, 0, 0)
                    result = AxType.StrType
                Case "__dotnet_start"
                    RequireStdArgCount(name, expr, 1, 1)
                    InferExprExpected(expr.Arguments(0), AxType.StrType, scope, "dotnet runtime config path")
                    result = AxType.IntegerType(IRType.I64)
                Case "__dotnet_resolve"
                    RequireStdArgCount(name, expr, 3, 3)
                    InferExprExpected(expr.Arguments(0), AxType.StrType, scope, "managed assembly path")
                    InferExprExpected(expr.Arguments(1), AxType.StrType, scope, "managed type name")
                    InferExprExpected(expr.Arguments(2), AxType.StrType, scope, "managed method name")
                    result = AxType.IntegerType(IRType.I64)
                Case "__dotnet_bind"
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                         "__dotnet_bind requires an expected function type",
                         "annotate the binding or parameter, e.g. (let ((f (-> Int Int Int) (__dotnet_bind handle))) ...)")
                    result = AxType.BottomType
                Case Else
                    Return False
            End Select
            Return True
        End Function

        Friend Function TryInferDotNetCallWithExpected(name As String, expr As CallExprNode, expected As AxType, scope As InferScope) As AxType
            If name <> "__dotnet_bind" Then Return Nothing
            RequireStdArgCount(name, expr, 1, 1)
            If expected Is Nothing OrElse Not expected.IsFunction Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                     "__dotnet_bind requires an expected function type (-> ...), found " & If(expected Is Nothing, "none", expected.Describe()),
                     "annotate the binding, e.g. (let ((f (-> Int Int Int) (__dotnet_bind handle))) ...)")
            End If
            Dim handleType = InferExpr(expr.Arguments(0), scope)
            If Not (handleType.IsInteger AndAlso Not handleType.IsVector) Then
                Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch,
                     "__dotnet_bind expects the Int handle returned by __dotnet_resolve, found " & handleType.Describe(), Nothing)
            End If
            _exprTypes(expr) = expected
            Return expected
        End Function

        Friend Function TryEmitDotNetCall(ctx As FunctionContext, name As String, callExpr As CallExprNode, ByRef value As IRValue, ByRef handled As Boolean) As Boolean
            handled = False
            If Not name.StartsWith("__dotnet_", StringComparison.Ordinal) Then Return False
            handled = True
            Select Case name
                Case "__dotnet_probe"
                    value = CallRuntime(ctx, "axm_dotnet_probe", IRType.Ptr)
                Case "__dotnet_error"
                    value = CallRuntime(ctx, "axm_dotnet_error", IRType.Ptr)
                Case "__dotnet_start"
                    Dim args = EvalArgs(ctx, callExpr)
                    value = CallRuntime(ctx, "axm_dotnet_start", IRType.I64, args(0))
                Case "__dotnet_resolve"
                    Dim args = EvalArgs(ctx, callExpr)
                    value = CallRuntime(ctx, "axm_dotnet_resolve", IRType.I64, args(0), args(1), args(2))
                Case "__dotnet_bind"
                    Dim args = EvalArgs(ctx, callExpr)
                    Dim fnPtr = EmitToPtr(ctx, args(0))
                    ' AXIOM closures are [code, captures...]; a managed [UnmanagedCallersOnly]
                    ' entry point with the closure word ABI can be used as a zero-capture closure directly.
                    value = CallRuntime(ctx, "axm_closure_new", IRType.Ptr, IRConstant.Int(0, 64), fnPtr)
                Case Else
                    handled = False
                    Return False
            End Select
            Return True
        End Function

    End Class

End Namespace
