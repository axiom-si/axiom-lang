Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Collections.Generic
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR
Imports Axiom.Syntax

Namespace CodeGen

    ''' <summary>
    ''' Internal compiler intrinsics used by Axiom.BCL.Cuda. They only exchange
    ''' validated vector pointers and scalar words with the optional runtime bridge.
    ''' </summary>
    Friend Partial Class LlvmIRGenerator

        Friend Function TryInferCudaCall(name As String, expr As CallExprNode, scope As InferScope, ByRef result As AxType) As Boolean
            Select Case name
                Case "__cuda_probe", "__cuda_error"
                    RequireStdArgCount(name, expr, 0, 0)
                    result = AxType.StrType
                Case "__cuda_compile"
                    RequireStdArgCount(name, expr, 2, 2)
                    InferExprExpected(expr.Arguments(0), AxType.StrType, scope, "CUDA module name")
                    InferExprExpected(expr.Arguments(1), AxType.StrType, scope, "CUDA source")
                    result = AxType.IntegerType(IRType.I64)
                Case "__cuda_launch"
                    RequireStdArgCount(name, expr, 16, 16)
                    InferExprExpected(expr.Arguments(0), AxType.IntegerType(IRType.I64), scope, "CUDA module handle")
                    InferExprExpected(expr.Arguments(1), AxType.StrType, scope, "CUDA kernel name")
                    For i As Integer = 2 To 8
                        InferExprExpected(expr.Arguments(i), AxType.IntegerType(IRType.I64), scope, "CUDA launch dimension")
                    Next
                    InferExprExpected(expr.Arguments(9), AxType.IntegerType(IRType.I64), scope, "CUDA element type")
                    Dim inputType = InferExpr(expr.Arguments(10), scope)
                    Dim inputLengthsType = InferExpr(expr.Arguments(11), scope)
                    Dim outputType = InferExpr(expr.Arguments(12), scope)
                    Dim outputLengthsType = InferExpr(expr.Arguments(13), scope)
                    Dim intArgsType = InferExpr(expr.Arguments(14), scope)
                    Dim floatArgsType = InferExpr(expr.Arguments(15), scope)
                    If Not IsCudaDataVec(inputType) OrElse Not IsCudaDataVec(outputType) OrElse
                       inputType.ElementType.IRType.Kind <> outputType.ElementType.IRType.Kind OrElse
                       inputType.ElementType.IRType.BitWidth <> outputType.ElementType.IRType.BitWidth Then
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "CUDA launch data vectors must have the same F64, F32 or U16 (FP16 bits) element type", Nothing)
                    End If
                    For Each checkedType In {inputLengthsType, outputLengthsType, intArgsType}
                        If Not checkedType.IsVec OrElse checkedType.ElementType.IRType.Kind <> IRTypeKind.Integer OrElse checkedType.ElementType.IRType.BitWidth <> 64 Then
                            Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "CUDA launch metadata arguments must be (Vec Int)", Nothing)
                        End If
                    Next
                    If Not IsCudaFloatVec(floatArgsType) OrElse floatArgsType.ElementType.IRType.Kind <> IRTypeKind.Float64 Then
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "CUDA launch floating-point scalars must be (Vec F64)", Nothing)
                    End If
                    result = AxType.IntegerType(IRType.I64)
                Case Else
                    Return False
            End Select
            Return True
        End Function

        Private Function IsCudaFloatVec(t As AxType) As Boolean
            If t Is Nothing OrElse Not t.IsVec OrElse t.ElementType Is Nothing Then Return False
            Dim kind = t.ElementType.IRType.Kind
            Return kind = IRTypeKind.Float64 OrElse kind = IRTypeKind.Float32
        End Function

        Private Function IsCudaDataVec(t As AxType) As Boolean
            If IsCudaFloatVec(t) Then Return True
            If t Is Nothing OrElse Not t.IsVec OrElse t.ElementType Is Nothing Then Return False
            ' The LLVM backend lowers both I16 and U16 to i16; AXIOM.BCL.Cuda
            ' stores IEEE binary16 bit patterns in Vec U16 and preserves all 16 bits.
            Return t.ElementType.IRType.Kind = IRTypeKind.Integer AndAlso t.ElementType.IRType.BitWidth = 16
        End Function

        Friend Function TryEmitCudaCall(ctx As FunctionContext, name As String, callExpr As CallExprNode, ByRef value As IRValue, ByRef handled As Boolean) As Boolean
            handled = False
            If Not name.StartsWith("__cuda_", StringComparison.Ordinal) Then Return False
            handled = True
            Dim args = EvalArgs(ctx, callExpr)
            Select Case name
                Case "__cuda_probe"
                    value = CallRuntime(ctx, "axm_cuda_probe", IRType.Ptr)
                Case "__cuda_error"
                    value = CallRuntime(ctx, "axm_cuda_error", IRType.Ptr)
                Case "__cuda_compile"
                    value = CallRuntime(ctx, "axm_cuda_compile", IRType.I64, args(0), args(1))
                Case "__cuda_launch"
                    Dim elementType = TypeOfExpr(callExpr.Arguments(10)).ElementType.IRType
                    Dim dtypeValue = If(elementType.Kind = IRTypeKind.Float32, IRConstant.Int(1, 64),
                                        If(elementType.Kind = IRTypeKind.Float64, IRConstant.Int(0, 64), IRConstant.Int(2, 64)))
                    value = CallRuntime(ctx, "axm_cuda_launch", IRType.I64,
                                        args(0), args(1), args(2), args(3), args(4), args(5), args(6), args(7), args(8),
                                        dtypeValue, args(10), args(11), args(12), args(13), args(14), args(15))
                Case Else
                    handled = False
                    Return False
            End Select
            Return True
        End Function

    End Class

End Namespace
