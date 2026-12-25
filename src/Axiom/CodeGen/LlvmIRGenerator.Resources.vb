Option Strict On
Option Explicit On
Option Infer On

Imports System
Imports System.Collections.Generic
Imports System.Globalization
Imports System.Linq
Imports System.Text
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR
Imports Axiom.Syntax

Namespace CodeGen

    ''' <summary>Compile-time named resources exposed through resource_text.</summary>
    Friend Partial Class LlvmIRGenerator

        Private ReadOnly _resourceGlobals As New Dictionary(Of String, String)(StringComparer.Ordinal)
        Private _resourceGlobalCounter As Integer

        Friend Function TryInferResourceCall(name As String, expr As CallExprNode, ByRef result As AxType) As Boolean
            If Not String.Equals(name, "resource_text", StringComparison.Ordinal) Then Return False
            If expr.Arguments.Count <> 1 Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "resource_text expects exactly one resource name argument", "usage: (resource_text ""cuda/kernels"")")
            End If
            Dim literal = TryCast(expr.Arguments(0), StringLiteralExprNode)
            If literal Is Nothing Then
                Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, "resource_text requires a string literal resource name", "resource names are resolved when the project is compiled")
            End If
            ResolveResource(literal.Value, expr.Arguments(0).Span)
            result = AxType.StrType
            Return True
        End Function

        Friend Function TryEmitResourceCall(ctx As FunctionContext, name As String, callExpr As CallExprNode, ByRef value As IRValue) As Boolean
            If Not String.Equals(name, "resource_text", StringComparison.Ordinal) Then Return False
            Dim literal = DirectCast(callExpr.Arguments(0), StringLiteralExprNode)
            Dim resource = ResolveResource(literal.Value, callExpr.Arguments(0).Span)
            Dim globalName = GetResourceGlobal(resource)
            value = CallRuntime(ctx, "axm_resource_text", IRType.Ptr, New IRGlobalRef(globalName, IRType.Ptr),
                                IRConstant.Int(resource.Content.LongLength, 64))
            Return True
        End Function

        Private Function ResolveResource(name As String, span As SourceSpan) As AxiomProjectResource
            Dim resource As AxiomProjectResource = Nothing
            If _resources IsNot Nothing AndAlso _resources.TryGetValue(If(name, String.Empty), resource) Then Return resource
            Dim available As String
            If _resources Is Nothing OrElse _resources.Count = 0 Then
                available = "this project declares no resources"
            Else
                available = "available resources: " & String.Join(", ", _resources.Keys.OrderBy(Function(k) k, StringComparer.Ordinal))
            End If
            Fail(span, DiagnosticCodes.IRUnsupported, "unknown embedded resource '" & If(name, String.Empty) & "'", available)
            Return Nothing
        End Function

        Private Function GetResourceGlobal(resource As AxiomProjectResource) As String
            Dim existing As String = Nothing
            If _resourceGlobals.TryGetValue(resource.Name, existing) Then Return existing
            _resourceGlobalCounter += 1
            Dim globalName = "axm_res_" & _resourceGlobalCounter.ToString(CultureInfo.InvariantCulture)
            Dim bytes(resource.Content.Length) As Byte
            Buffer.BlockCopy(resource.Content, 0, bytes, 0, resource.Content.Length)
            bytes(resource.Content.Length) = 0
            Dim sb As New StringBuilder("c""")
            For Each b As Byte In bytes
                If b >= 32 AndAlso b <= 126 AndAlso b <> 34 AndAlso b <> 92 Then
                    sb.Append(ChrW(b))
                Else
                    sb.Append("\").Append(b.ToString("X2", CultureInfo.InvariantCulture))
                End If
            Next
            sb.Append("""")
            Dim constant As New IRConstant(IRType.Array(IRType.I8, bytes.Length), sb.ToString())
            _module.AddGlobal(New IRGlobalVariable(globalName, constant.Type, constant, isConstant:=True,
                                                  linkage:=IRLinkage.Internal, isUnnamedAddr:=True))
            _resourceGlobals(resource.Name) = globalName
            Return globalName
        End Function

    End Class

End Namespace
