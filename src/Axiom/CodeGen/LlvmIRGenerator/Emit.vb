Imports System.Globalization
Imports System.Text
Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen

    Partial Friend Class LlvmIRGenerator

        ' -----------------------------------------------------------------
        ' Module / function emission
        ' -----------------------------------------------------------------

        Private Sub EmitModule()
            _module = New IRModule(_moduleName) With {
                .TargetTriple = _targetTriple,
                .SourceFileName = _sourceFileName
            }
            _stringGlobals = New Dictionary(Of String, String)(StringComparer.Ordinal)

            EnsureRuntime()

            If IsLibraryModuleKind() Then
                _module.AddGlobal(New IRGlobalVariable(_libraryInitedGlobal, IRType.I1, IRConstant.Bool(False), isConstant:=False, linkage:=IRLinkage.Internal))
            End If

            For Each g In _globals.Values
                Dim init = ZeroConstant(g.ValueType.IRType)
                _module.AddGlobal(New IRGlobalVariable(g.IRName, g.ValueType.IRType, init, isConstant:=False, linkage:=IRLinkage.Internal))
            Next

            If IsLibraryModuleKind() Then
                _libraryInitObject = New IRFunction(LibraryInitFunction, IRType.Void, New List(Of IRParameter)(), isDeclaration:=True) With {
                    .Linkage = IRLinkage.Internal
                }
                _module.AddFunction(_libraryInitObject)
            End If

            ' Declare functions imported from referenced static AXIOM libraries.
            If _externalFunctions IsNot Nothing Then
                For Each sig In _functions.Values
                    If sig.IsExternal Then
                        Dim extParams As New List(Of IRParameter)()
                        For i As Integer = 0 To sig.ParameterTypes.Count - 1
                            extParams.Add(New IRParameter("p" & i.ToString(CultureInfo.InvariantCulture), sig.ParameterTypes(i).IRType))
                        Next
                        _module.AddFunction(New IRFunction(sig.IRName, sig.ReturnType.IRType, extParams, isDeclaration:=True))
                    End If
                Next
            End If

            ' Add all user function symbols up front so forward/mutual recursion resolves in one module.
            For Each form In _forms
                _currentFileName = FormFile(form)
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then CreateFunctionObject(defn)
            Next

            For Each form In _forms
                _currentFileName = FormFile(form)
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then PopulateFunction(defn)
            Next

            If IsLibraryModuleKind() AndAlso ExportedFunctions IsNot Nothing Then
                EmitExportWrappers()
            End If

            If IsLibraryModuleKind() Then
                EmitLibraryInitFunction()
            Else
                EmitEntryFunction()
            End If
        End Sub

        Private Function GetExportStructType(t As AxType) As IRType
            Dim existing As IRType = Nothing
            If _exportStructTypes.TryGetValue(t.RecordName, existing) Then Return existing
            Dim fieldTypes As New List(Of IRType)()
            For Each ft In t.TupleElements
                If ft.IsBool Then
                    fieldTypes.Add(IRType.I8)
                Else
                    fieldTypes.Add(ft.IRType)
                End If
            Next
            Dim structType = _module.AddStructType(RecordCName(t.RecordName), fieldTypes.ToArray())
            _exportStructTypes(t.RecordName) = structType
            Return structType
        End Function

        Private Function ExportAbiIrType(t As AxType) As IRType
            If t Is Nothing OrElse t.IsUnit OrElse t.IsBottom Then Return IRType.Void
            If IsCReprRecord(t) Then Return GetExportStructType(t)
            Return t.IRType
        End Function

        Private Function EmitStructFieldPtr(ctx As FunctionContext, structType As IRType, basePointer As IRValue, fieldIndex As Integer) As IRRegister
            Dim reg = NewRegister(ctx, IRType.Ptr, "fgep")
            Dim indices As New List(Of IRValue) From {IRConstant.Int(0, 32), IRConstant.Int(fieldIndex, 32)}
            Dim inst As New IRGetElementPtrInstruction(structType, basePointer, indices) With {.Result = reg}
            ctx.CurrentBlock.Add(inst)
            Return reg
        End Function

        Private Sub EmitExportWrappers()
            For Each apiFn In ExportedFunctions
                Dim sig As FunctionSignature = Nothing
                If Not _functions.TryGetValue(apiFn.Name, sig) Then Continue For
                Dim retIr = ExportAbiIrType(sig.ReturnType)
                Dim params As New List(Of IRParameter)()
                For i As Integer = 0 To sig.ParameterTypes.Count - 1
                    params.Add(New IRParameter("w" & i.ToString(CultureInfo.InvariantCulture), ExportAbiIrType(sig.ParameterTypes(i))))
                Next
                Dim linkage As IRLinkage = ExportFunctionLinkage()
                Dim fn As New IRFunction(apiFn.SymbolName, retIr, params, isDeclaration:=False) With {
                    .Linkage = linkage
                }
                _module.AddFunction(fn)
                Dim entry = fn.AddBlock("entry")
                Dim ctx As New FunctionContext(fn, entry)
                ctx.CurrentBlock = entry
                ctx.BlockTerminated = False

                Dim callArgs As New List(Of IRValue)()
                For i As Integer = 0 To sig.ParameterTypes.Count - 1
                    Dim pt = sig.ParameterTypes(i)
                    Dim paramReg As New IRRegister("w" & i.ToString(CultureInfo.InvariantCulture), ExportAbiIrType(pt))
                    If IsCReprRecord(pt) Then
                        Dim structType = GetExportStructType(pt)
                        Dim slot = EmitAlloca(ctx, structType, "recin")
                        EmitStore(ctx, slot, structType, paramReg)
                        Dim tup = CallRuntime(ctx, "axm_tuple_new", IRType.Ptr, IRConstant.Int(pt.TupleElements.Count, 64))
                        For j As Integer = 0 To pt.TupleElements.Count - 1
                            Dim ft = pt.TupleElements(j)
                            Dim fieldPtr = EmitStructFieldPtr(ctx, structType, slot, j)
                            Dim fieldIr = If(ft.IsBool, IRType.I8, ft.IRType)
                            Dim raw = EmitLoad(ctx, fieldPtr, fieldIr)
                            Dim word As IRValue
                            If ft.IsBool Then
                                Dim b = EmitCast(ctx, IRCastOp.Trunc, raw, IRType.I8, IRType.I1)
                                word = EmitToWord(ctx, b, ft)
                            Else
                                word = EmitToWord(ctx, raw, ft)
                            End If
                            CallRuntimeVoid(ctx, "axm_tuple_set", tup, IRConstant.Int(j, 64), word)
                        Next
                        callArgs.Add(tup)
                    ElseIf IsBigIntType(pt) Then
                        ' C ABI passes AXIOM Int as a plain int64_t; internal Int is a boxed bignum word.
                        callArgs.Add(CallRuntime(ctx, "axm_int_from_i64", IRType.I64, paramReg))
                    Else
                        callArgs.Add(paramReg)
                    End If
                Next

                Dim result As IRRegister = Nothing
                If sig.ReturnType.IsVoid Then
                    EmitCall(ctx, IRType.Void, New IRGlobalRef(sig.IRName), callArgs)
                Else
                    result = EmitCall(ctx, sig.ReturnType.IRType, New IRGlobalRef(sig.IRName), callArgs)
                    If IsBigIntType(sig.ReturnType) Then
                        result = CallRuntime(ctx, "axm_int_to_i64", IRType.I64, result)
                    End If
                End If

                If sig.ReturnType.IsVoid Then
                    EmitRetVoid(ctx)
                ElseIf IsCReprRecord(sig.ReturnType) Then
                    Dim structType = GetExportStructType(sig.ReturnType)
                    Dim outSlot = EmitAlloca(ctx, structType, "recout")
                    For j As Integer = 0 To sig.ReturnType.TupleElements.Count - 1
                        Dim ft = sig.ReturnType.TupleElements(j)
                        Dim word = CallRuntime(ctx, "axm_tuple_get", IRType.I64, result, IRConstant.Int(j, 64))
                        Dim typed = EmitFromWord(ctx, word, ft)
                        Dim fieldPtr = EmitStructFieldPtr(ctx, structType, outSlot, j)
                        If ft.IsBool Then
                            Dim b8 = EmitCast(ctx, IRCastOp.ZExt, typed, IRType.I1, IRType.I8)
                            EmitStore(ctx, fieldPtr, IRType.I8, b8)
                        Else
                            EmitStore(ctx, fieldPtr, ft.IRType, typed)
                        End If
                    Next
                    Dim structVal = EmitLoad(ctx, outSlot, structType)
                    EmitRet(ctx, structVal)
                Else
                    EmitRet(ctx, result)
                End If
            Next
        End Sub

        Private Function ZeroConstant(t As IRType) As IRConstant
            If t.Kind = IRTypeKind.Pointer Then Return IRConstant.NullPtr()
            If t.Kind = IRTypeKind.[Integer] AndAlso t.BitWidth = 1 Then Return IRConstant.Bool(False)
            Return IRConstant.Zero(t)
        End Function

        Private Shared Function FloatConstant(value As Double, t As IRType) As IRConstant
            Dim text = value.ToString("R", CultureInfo.InvariantCulture)
            If Not text.Contains(".") Then
                Dim e = text.IndexOfAny(New Char() {"E"c, "e"c})
                If e >= 0 Then
                    text = text.Substring(0, e) & ".0" & text.Substring(e)
                Else
                    text &= ".0"
                End If
            End If
            Return New IRConstant(t, text)
        End Function

        Private Shared Function AxiomStringConstant(text As String) As IRConstant
            Dim bytes As New List(Of Byte)(Encoding.UTF8.GetBytes(If(text, String.Empty)))
            bytes.Add(0)
            Dim sb As New StringBuilder("c""")
            For Each b As Byte In bytes
                If b >= 32 AndAlso b <= 126 AndAlso b <> 34 AndAlso b <> 92 Then
                    sb.Append(ChrW(b))
                Else
                    sb.Append("\").Append(b.ToString("X2", CultureInfo.InvariantCulture))
                End If
            Next
            sb.Append("""")
            Return New IRConstant(IRType.Array(IRType.I8, bytes.Count), sb.ToString())
        End Function

        Private Function GetStringGlobal(text As String) As String
            Dim value = If(text, String.Empty)
            Dim existing As String = Nothing
            If _stringGlobals.TryGetValue(value, existing) Then Return existing
            _stringCounter += 1
            Dim name = "axm_str_" & _stringCounter.ToString(CultureInfo.InvariantCulture)
            Dim constant = AxiomStringConstant(value)
            _module.AddGlobal(New IRGlobalVariable(name, constant.Type, constant, isConstant:=True, linkage:=IRLinkage.Internal, isUnnamedAddr:=True))
            _stringGlobals(value) = name
            Return name
        End Function

        Private Function NewHelperFunction(name As String, returnType As IRType, ParamArray parameters As IRParameter()) As FunctionContext
            Dim fn As New IRFunction(name, returnType, parameters, isDeclaration:=False) With {
                .Linkage = IRLinkage.Internal
            }
            _module.AddFunction(fn)
            Dim entry = fn.AddBlock("entry")
            Dim ctx As New FunctionContext(fn, entry)
            ctx.CurrentBlock = entry
            ctx.BlockTerminated = False
            Return ctx
        End Function

        Private Function IsLibraryModuleKind() As Boolean
            Return _moduleKind = AxiomModuleKind.Library OrElse _moduleKind = AxiomModuleKind.StaticLibrary
        End Function

        ''' <summary>
        ''' dllexport is only valid for COFF/Windows objects; ELF shared libraries export default
        ''' external symbols, so Linux libraries keep the plain public linkage.
        ''' </summary>
        Private Function ExportFunctionLinkage() As IRLinkage
            If _moduleKind = AxiomModuleKind.Library AndAlso Not PlatformTarget.IsLinuxTarget(_targetTriple) Then
                Return IRLinkage.DLLExport
            End If
            Return IRLinkage.Public
        End Function

        Private Sub CreateFunctionObject(defn As DefnDeclaration)
            Dim sig = _functions(defn.Name)
            Dim params As New List(Of IRParameter)()
            For i As Integer = 0 To sig.ParameterTypes.Count - 1
                params.Add(New IRParameter("p" & i.ToString(CultureInfo.InvariantCulture), sig.ParameterTypes(i).IRType))
            Next
            Dim linkage As IRLinkage = IRLinkage.Internal
            If sig.IsExported AndAlso IsLibraryModuleKind() Then
                linkage = ExportFunctionLinkage()
            End If
            Dim fn As New IRFunction(sig.IRName, sig.ReturnType.IRType, params, isDeclaration:=True) With {
                .Linkage = linkage
            }
            _module.AddFunction(fn)
            _functionObjects(sig.Name) = fn
        End Sub

        Private Sub PopulateFunction(defn As DefnDeclaration)
            Dim sig = _functions(defn.Name)
            Dim fn = _functionObjects(sig.Name)
            fn.IsDeclaration = False
            Dim entry = fn.AddBlock("entry")
            Dim ctx As New FunctionContext(fn, entry)
            ctx.CurrentBlock = entry
            ctx.BlockTerminated = False
            ctx.PushScope()

            For i As Integer = 0 To defn.Parameters.Count - 1
                Dim pt = sig.ParameterTypes(i)
                Dim slot = EmitAlloca(ctx, pt.IRType, "param")
                EmitStore(ctx, slot, pt.IRType, New IRRegister("p" & i.ToString(CultureInfo.InvariantCulture), pt.IRType))
                ctx.AddVariable(defn.Parameters(i).Name, pt, slot)
            Next

            If IsLibraryModuleKind() AndAlso sig.IsExported Then
                EmitCall(ctx, IRType.Void, New IRGlobalRef(LibraryInitFunction), New List(Of IRValue)())
            End If

            Dim bodyValue = EmitExprList(ctx, defn.Body)
            If Not ctx.BlockTerminated Then
                If sig.ReturnType.IsUnit Then
                    EmitRetVoid(ctx)
                ElseIf bodyValue IsNot Nothing Then
                    EmitRet(ctx, bodyValue)
                Else
                    EmitRawUnreachable(ctx)
                End If
            End If
            ctx.PopScope()
        End Sub

        Private Sub EmitLibraryInitFunction()
            Dim fn = _libraryInitObject
            fn.IsDeclaration = False
            Dim entry = fn.AddBlock("entry")
            Dim ctx As New FunctionContext(fn, entry)
            ctx.CurrentBlock = entry
            ctx.BlockTerminated = False

            Dim runBlock = NewBlock(ctx, "init_run")
            Dim doneBlock = NewBlock(ctx, "init_done")
            Dim inited = EmitLoad(ctx, New IRGlobalRef(_libraryInitedGlobal), IRType.I1)
            EmitCondBr(ctx, inited, doneBlock.Label, runBlock.Label)

            SwitchBlock(ctx, runBlock)
            EmitStore(ctx, New IRGlobalRef(_libraryInitedGlobal), IRType.I1, IRConstant.Bool(True))
            For Each form In _forms
                If ctx.BlockTerminated Then Exit For
                _currentFileName = FormFile(form)
                Dim defDecl = TryCast(form, DefDeclaration)
                If defDecl IsNot Nothing Then
                    Dim g = _globals(defDecl.Name)
                    Dim value = EmitExpr(ctx, defDecl.Value)
                    If Not ctx.BlockTerminated Then
                        EmitStore(ctx, New IRGlobalRef(g.IRName), g.ValueType.IRType, value)
                    End If
                Else
                    Dim expr = TryCast(form, ExprNode)
                    If expr IsNot Nothing Then EmitExpr(ctx, expr)
                End If
            Next
            If Not ctx.BlockTerminated Then EmitBr(ctx, doneBlock.Label)

            SwitchBlock(ctx, doneBlock)
            EmitRetVoid(ctx)
        End Sub

        Private Sub EmitEntryFunction()
            Dim fn As New IRFunction("main", IRType.I32, New List(Of IRParameter)(), isDeclaration:=False)
            _module.AddFunction(fn)
            Dim entry = fn.AddBlock("entry")
            Dim ctx As New FunctionContext(fn, entry)
            ctx.CurrentBlock = entry
            ctx.BlockTerminated = False

            For Each form In _forms
                If ctx.BlockTerminated Then Exit For
                _currentFileName = FormFile(form)
                Dim defDecl = TryCast(form, DefDeclaration)
                If defDecl IsNot Nothing Then
                    Dim g = _globals(defDecl.Name)
                    Dim value = EmitExpr(ctx, defDecl.Value)
                    If Not ctx.BlockTerminated Then
                        EmitStore(ctx, New IRGlobalRef(g.IRName), g.ValueType.IRType, value)
                    End If
                Else
                    Dim expr = TryCast(form, ExprNode)
                    If expr IsNot Nothing Then
                        EmitExpr(ctx, expr)
                    End If
                End If
            Next

            If Not ctx.BlockTerminated Then
                Dim mainSig As FunctionSignature = Nothing
                If _functions.TryGetValue("main", mainSig) AndAlso mainSig.ParameterTypes.Count = 0 Then
                    Dim result As IRValue = Nothing
                    If Not mainSig.ReturnType.IsUnit Then
                        result = EmitCall(ctx, mainSig.ReturnType.IRType, New IRGlobalRef(mainSig.IRName), New List(Of IRValue)())
                    Else
                        EmitCall(ctx, IRType.Void, New IRGlobalRef(mainSig.IRName), New List(Of IRValue)())
                    End If
                    If Not ctx.BlockTerminated AndAlso mainSig.ReturnType.IsInteger AndAlso result IsNot Nothing Then
                        Dim retVal As IRValue = result
                        If IsBigIntType(mainSig.ReturnType) Then
                            ' Int is a boxed bignum word: convert to the numeric value before narrowing.
                            Dim asI64 = CallRuntime(ctx, "axm_int_to_i64", IRType.I64, result)
                            retVal = EmitCast(ctx, IRCastOp.Trunc, asI64, IRType.I64, IRType.I32)
                        ElseIf mainSig.ReturnType.IRType.BitWidth > 32 Then
                            retVal = EmitCast(ctx, IRCastOp.Trunc, result, mainSig.ReturnType.IRType, IRType.I32)
                        ElseIf mainSig.ReturnType.IRType.BitWidth < 32 Then
                            retVal = EmitCast(ctx, IRCastOp.SExt, result, mainSig.ReturnType.IRType, IRType.I32)
                        End If
                        EmitRet(ctx, retVal)
                        Return
                    End If
                End If
                EmitRet(ctx, IRConstant.Int(0, 32))
            End If
        End Sub

        ' -----------------------------------------------------------------
        ' Runtime helpers (putchar/getchar based, no varargs needed)
        ' -----------------------------------------------------------------

        Private Sub EnsureRuntime()
            If _runtimeReady Then Return
            _runtimeReady = True

            _module.DeclareFunction("putchar", IRType.I32, IRType.I32)
            _module.DeclareFunction("getchar", IRType.I32)
            _module.DeclareFunction("abort", IRType.Void)

            GetStringGlobal("true")
            GetStringGlobal("false")

            BuildRuntimePrintStr()
            BuildRuntimePrintU64()
            BuildRuntimePrintI64()
            BuildRuntimePrintBool()
            BuildRuntimeReadInt()
        End Sub

        Private Sub BuildRuntimePrintStr()
            Dim ctx = NewHelperFunction(RtPrintStr, IRType.Void, New IRParameter("s", IRType.Ptr))
            Dim pSlot = EmitAlloca(ctx, IRType.Ptr, "p")
            EmitStore(ctx, pSlot, IRType.Ptr, New IRRegister("s", IRType.Ptr))

            Dim loopBlock = NewBlock(ctx, "loop")
            Dim bodyBlock = NewBlock(ctx, "body")
            Dim exitBlock = NewBlock(ctx, "exit")
            EmitBr(ctx, loopBlock.Label)

            SwitchBlock(ctx, loopBlock)
            Dim pVal = EmitLoad(ctx, pSlot, IRType.Ptr)
            Dim ch = EmitLoad(ctx, pVal, IRType.I8)
            Dim isZero = EmitCompare(ctx, IRCompareOp.EQ, ch, IRConstant.Int(0, 8), IRType.I8)
            EmitCondBr(ctx, isZero, exitBlock.Label, bodyBlock.Label)

            SwitchBlock(ctx, bodyBlock)
            Dim ch32 = EmitCast(ctx, IRCastOp.ZExt, ch, IRType.I8, IRType.I32)
            EmitRuntimeCall(ctx, "putchar", IRType.I32, ch32)
            Dim p2 = EmitLoad(ctx, pSlot, IRType.Ptr)
            Dim nextP = EmitGep(ctx, IRType.I8, p2, IRConstant.Int(1, 64))
            EmitStore(ctx, pSlot, IRType.Ptr, nextP)
            EmitBr(ctx, loopBlock.Label)

            SwitchBlock(ctx, exitBlock)
            EmitRetVoid(ctx)
        End Sub

        Private Sub BuildRuntimePrintU64()
            Dim ctx = NewHelperFunction(RtPrintU64, IRType.Void, New IRParameter("x", IRType.I64))
            Dim x = New IRRegister("x", IRType.I64)

            Dim printBlock = NewBlock(ctx, "print")
            Dim recurBlock = NewBlock(ctx, "recur")
            Dim isSmall = EmitCompare(ctx, IRCompareOp.ULT, x, IRConstant.Int(10, 64), IRType.I64)
            EmitCondBr(ctx, isSmall, printBlock.Label, recurBlock.Label)

            SwitchBlock(ctx, recurBlock)
            Dim q = EmitBinary(ctx, IRBinaryOp.UDiv, x, IRConstant.Int(10, 64), IRType.I64)
            EmitRuntimeCall(ctx, RtPrintU64, IRType.Void, q)
            Dim r = EmitBinary(ctx, IRBinaryOp.URem, x, IRConstant.Int(10, 64), IRType.I64)
            EmitBr(ctx, printBlock.Label)

            SwitchBlock(ctx, printBlock)
            Dim incoming As New List(Of (IRValue, String))()
            incoming.Add((CType(x, IRValue), ctx.EntryBlock.Label))
            incoming.Add((CType(r, IRValue), recurBlock.Label))
            Dim digitReg = NewRegister(ctx, IRType.I64, "d")
            Dim phi As New IRPHIInstruction(IRType.I64, incoming) With {.Result = digitReg}
            ctx.CurrentBlock.Add(phi)
            Dim digit32 = EmitCast(ctx, IRCastOp.Trunc, digitReg, IRType.I64, IRType.I32)
            Dim ch = EmitBinary(ctx, IRBinaryOp.[Add], digit32, IRConstant.Int(48, 32), IRType.I32)
            EmitRuntimeCall(ctx, "putchar", IRType.I32, ch)
            EmitRetVoid(ctx)
        End Sub

        Private Sub BuildRuntimePrintI64()
            Dim ctx = NewHelperFunction(RtPrintI64, IRType.Void, New IRParameter("x", IRType.I64))
            Dim x = New IRRegister("x", IRType.I64)

            Dim zeroBlock = NewBlock(ctx, "zero")
            Dim nonZeroBlock = NewBlock(ctx, "nonzero")
            Dim negBlock = NewBlock(ctx, "neg")
            Dim posBlock = NewBlock(ctx, "pos")

            Dim isZero = EmitCompare(ctx, IRCompareOp.EQ, x, IRConstant.Int(0, 64), IRType.I64)
            EmitCondBr(ctx, isZero, zeroBlock.Label, nonZeroBlock.Label)

            SwitchBlock(ctx, zeroBlock)
            EmitRuntimeCall(ctx, "putchar", IRType.I32, IRConstant.Int(48, 32))
            EmitRetVoid(ctx)

            SwitchBlock(ctx, nonZeroBlock)
            Dim isNeg = EmitCompare(ctx, IRCompareOp.SLT, x, IRConstant.Int(0, 64), IRType.I64)
            EmitCondBr(ctx, isNeg, negBlock.Label, posBlock.Label)

            SwitchBlock(ctx, negBlock)
            EmitRuntimeCall(ctx, "putchar", IRType.I32, IRConstant.Int(45, 32))
            Dim absVal = EmitBinary(ctx, IRBinaryOp.[Sub], IRConstant.Int(0, 64), x, IRType.I64)
            EmitRuntimeCall(ctx, RtPrintU64, IRType.Void, absVal)
            EmitRetVoid(ctx)

            SwitchBlock(ctx, posBlock)
            EmitRuntimeCall(ctx, RtPrintU64, IRType.Void, x)
            EmitRetVoid(ctx)
        End Sub

        Private Sub BuildRuntimePrintBool()
            Dim ctx = NewHelperFunction(RtPrintBool, IRType.Void, New IRParameter("b", IRType.I1))
            Dim b = New IRRegister("b", IRType.I1)
            Dim trueBlock = NewBlock(ctx, "true")
            Dim falseBlock = NewBlock(ctx, "false")
            EmitCondBr(ctx, b, trueBlock.Label, falseBlock.Label)

            SwitchBlock(ctx, trueBlock)
            EmitRuntimeCall(ctx, RtPrintStr, IRType.Void, New IRGlobalRef(GetStringGlobal("true"), IRType.Ptr))
            EmitRetVoid(ctx)

            SwitchBlock(ctx, falseBlock)
            EmitRuntimeCall(ctx, RtPrintStr, IRType.Void, New IRGlobalRef(GetStringGlobal("false"), IRType.Ptr))
            EmitRetVoid(ctx)
        End Sub

        Private Sub BuildRuntimeReadInt()
            Dim ctx = NewHelperFunction(RtReadInt, IRType.I64)
            Dim cSlot = EmitAlloca(ctx, IRType.I32, "c")
            Dim accSlot = EmitAlloca(ctx, IRType.I64, "acc")
            Dim negSlot = EmitAlloca(ctx, IRType.I1, "neg")
            EmitStore(ctx, accSlot, IRType.I64, IRConstant.Int(0, 64))
            EmitStore(ctx, negSlot, IRType.I1, IRConstant.Bool(False))

            Dim skipBlock = NewBlock(ctx, "skip")
            Dim signBlock = NewBlock(ctx, "sign")
            Dim readBlock = NewBlock(ctx, "read")
            Dim digitsBlock = NewBlock(ctx, "digits")
            Dim bodyBlock = NewBlock(ctx, "body")
            Dim doneBlock = NewBlock(ctx, "done")
            EmitBr(ctx, skipBlock.Label)

            SwitchBlock(ctx, skipBlock)
            Dim ch = EmitRuntimeCall(ctx, "getchar", IRType.I32)
            EmitStore(ctx, cSlot, IRType.I32, ch)
            Dim leSpace = EmitCompare(ctx, IRCompareOp.SLE, ch, IRConstant.Int(32, 32), IRType.I32)
            Dim isEof = EmitCompare(ctx, IRCompareOp.SLT, ch, IRConstant.Int(0, 32), IRType.I32)
            Dim notEof = EmitBinary(ctx, IRBinaryOp.[Xor], isEof, IRConstant.Bool(True), IRType.I1)
            Dim keepSkip = EmitBinary(ctx, IRBinaryOp.[And], leSpace, notEof, IRType.I1)
            EmitCondBr(ctx, keepSkip, skipBlock.Label, signBlock.Label)

            SwitchBlock(ctx, signBlock)
            Dim c1 = EmitLoad(ctx, cSlot, IRType.I32)
            Dim isMinus = EmitCompare(ctx, IRCompareOp.EQ, c1, IRConstant.Int(45, 32), IRType.I32)
            EmitStore(ctx, negSlot, IRType.I1, isMinus)
            EmitCondBr(ctx, isMinus, readBlock.Label, digitsBlock.Label)

            SwitchBlock(ctx, readBlock)
            Dim ch2 = EmitRuntimeCall(ctx, "getchar", IRType.I32)
            EmitStore(ctx, cSlot, IRType.I32, ch2)
            EmitBr(ctx, digitsBlock.Label)

            SwitchBlock(ctx, digitsBlock)
            Dim cd = EmitLoad(ctx, cSlot, IRType.I32)
            Dim ge = EmitCompare(ctx, IRCompareOp.SGE, cd, IRConstant.Int(48, 32), IRType.I32)
            Dim le = EmitCompare(ctx, IRCompareOp.SLE, cd, IRConstant.Int(57, 32), IRType.I32)
            Dim isDigit = EmitBinary(ctx, IRBinaryOp.[And], ge, le, IRType.I1)
            EmitCondBr(ctx, isDigit, bodyBlock.Label, doneBlock.Label)

            SwitchBlock(ctx, bodyBlock)
            Dim acc = EmitLoad(ctx, accSlot, IRType.I64)
            Dim ccur = EmitLoad(ctx, cSlot, IRType.I32)
            Dim d32 = EmitBinary(ctx, IRBinaryOp.[Sub], ccur, IRConstant.Int(48, 32), IRType.I32)
            Dim d64 = EmitCast(ctx, IRCastOp.SExt, d32, IRType.I32, IRType.I64)
            Dim a10 = EmitBinary(ctx, IRBinaryOp.Mul, acc, IRConstant.Int(10, 64), IRType.I64)
            Dim sum = EmitBinary(ctx, IRBinaryOp.[Add], a10, d64, IRType.I64)
            EmitStore(ctx, accSlot, IRType.I64, sum)
            Dim ch3 = EmitRuntimeCall(ctx, "getchar", IRType.I32)
            EmitStore(ctx, cSlot, IRType.I32, ch3)
            EmitBr(ctx, digitsBlock.Label)

            SwitchBlock(ctx, doneBlock)
            Dim accVal = EmitLoad(ctx, accSlot, IRType.I64)
            Dim negVal = EmitLoad(ctx, negSlot, IRType.I1)
            Dim negAcc = EmitBinary(ctx, IRBinaryOp.[Sub], IRConstant.Int(0, 64), accVal, IRType.I64)
            Dim result = EmitSelect(ctx, negVal, negAcc, accVal, IRType.I64)
            Dim boxed = CallRuntime(ctx, "axm_int_from_i64", IRType.I64, result)
            EmitRet(ctx, boxed)
        End Sub

        ' -----------------------------------------------------------------
        ' Low-level IR emission helpers
        ' -----------------------------------------------------------------

        Private Function NewRegister(ctx As FunctionContext, t As IRType, prefix As String) As IRRegister
            ctx.RegCounter += 1
            Return New IRRegister(prefix & ctx.RegCounter.ToString(CultureInfo.InvariantCulture), t)
        End Function

        Private Function NewBlock(ctx As FunctionContext, hint As String) As IRBasicBlock
            ctx.RegCounter += 1
            Return ctx.Fn.AddBlock(hint & ctx.RegCounter.ToString(CultureInfo.InvariantCulture))
        End Function

        Private Sub SwitchBlock(ctx As FunctionContext, block As IRBasicBlock)
            ctx.CurrentBlock = block
            ctx.BlockTerminated = False
        End Sub

        Private Function EmitAlloca(ctx As FunctionContext, valueType As IRType, Optional hint As String = "a") As IRRegister
            Dim reg = NewRegister(ctx, IRType.Ptr, "a")
            Dim inst As New IRAllocaInstruction(valueType) With {.Result = reg}
            ctx.EntryBlock.Instructions.Insert(0, inst)
            Return reg
        End Function

        Private Function EmitLoad(ctx As FunctionContext, pointer As IRValue, valueType As IRType) As IRRegister
            Dim reg = NewRegister(ctx, valueType, "ld")
            Dim inst As New IRLoadInstruction(valueType, pointer) With {.Result = reg}
            ctx.CurrentBlock.Add(inst)
            Return reg
        End Function

        Private Sub EmitStore(ctx As FunctionContext, pointer As IRValue, valueType As IRType, value As IRValue)
            If value Is Nothing Then
                Fail(New SourceSpan(New SourcePosition(1, 1, 0), New SourcePosition(1, 1, 0)), DiagnosticCodes.IRCompileFailure, "internal error: store of an empty value", Nothing)
            End If
            ctx.CurrentBlock.Add(New IRStoreInstruction(valueType, value, pointer))
        End Sub

        Private Function EmitBinary(ctx As FunctionContext, op As IRBinaryOp, left As IRValue, right As IRValue, operandType As IRType) As IRRegister
            Dim reg = NewRegister(ctx, operandType, "bin")
            Dim inst As New IRBinaryInstruction(op, left, right, operandType) With {.Result = reg}
            ctx.CurrentBlock.Add(inst)
            Return reg
        End Function

        Private Function EmitCompare(ctx As FunctionContext, op As IRCompareOp, left As IRValue, right As IRValue, operandType As IRType) As IRRegister
            Dim resultType = If(operandType.Kind = IRTypeKind.Vector, IRType.Vector(IRType.I1, operandType.Count), IRType.I1)
            Dim reg = NewRegister(ctx, resultType, "cmp")
            Dim inst As New IRCompareInstruction(op, left, right, operandType) With {.Result = reg}
            ctx.CurrentBlock.Add(inst)
            Return reg
        End Function

        Private Function EmitCast(ctx As FunctionContext, op As IRCastOp, value As IRValue, sourceType As IRType, targetType As IRType) As IRRegister
            Dim reg = NewRegister(ctx, targetType, "cast")
            Dim inst As New IRCastInstruction(op, value, targetType) With {.Result = reg}
            ctx.CurrentBlock.Add(inst)
            Return reg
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

        Private Function EmitRuntimeCall(ctx As FunctionContext, name As String, returnType As IRType, ParamArray args As IRValue()) As IRRegister
            Return EmitCall(ctx, returnType, New IRGlobalRef(name), args)
        End Function

        Private Function EmitGep(ctx As FunctionContext, sourceElementType As IRType, basePointer As IRValue, index As IRValue) As IRRegister
            Dim reg = NewRegister(ctx, IRType.Ptr, "gep")
            Dim indices As New List(Of IRValue) From {index}
            Dim inst As New IRGetElementPtrInstruction(sourceElementType, basePointer, indices) With {.Result = reg}
            ctx.CurrentBlock.Add(inst)
            Return reg
        End Function

        Private Function EmitSelect(ctx As FunctionContext, condition As IRValue, trueValue As IRValue, falseValue As IRValue, valueType As IRType) As IRRegister
            Dim reg = NewRegister(ctx, valueType, "sel")
            Dim condTypeName = If(condition.Type, IRType.I1).ToString()
            Dim typeName = valueType.ToString()
            Dim text = "%" & reg.Name & " = select " & condTypeName & " " & condition.ToString() &
                       ", " & typeName & " " & trueValue.ToString() &
                       ", " & typeName & " " & falseValue.ToString()
            ctx.CurrentBlock.Add(New IRRawInstruction(text))
            Return reg
        End Function

        Private Sub EmitRaw(ctx As FunctionContext, text As String)
            ctx.CurrentBlock.Add(New IRRawInstruction(text))
        End Sub

        Private Sub EmitRawUnreachable(ctx As FunctionContext)
            EmitRaw(ctx, "unreachable")
            ctx.BlockTerminated = True
        End Sub

        Private Sub EmitBr(ctx As FunctionContext, label As String)
            ctx.CurrentBlock.Add(New IRBranchInstruction(label))
            ctx.BlockTerminated = True
        End Sub

        Private Sub EmitCondBr(ctx As FunctionContext, condition As IRValue, trueLabel As String, falseLabel As String)
            ctx.CurrentBlock.Add(New IRConditionalBranchInstruction(condition, trueLabel, falseLabel))
            ctx.BlockTerminated = True
        End Sub

        Private Sub EmitRet(ctx As FunctionContext, value As IRValue)
            ctx.CurrentBlock.Add(New IRReturnInstruction(value))
            ctx.BlockTerminated = True
        End Sub

        Private Sub EmitRetVoid(ctx As FunctionContext)
            ctx.CurrentBlock.Add(New IRReturnInstruction(Nothing))
            ctx.BlockTerminated = True
        End Sub

        ' -----------------------------------------------------------------
        ' Expression emission
        ' -----------------------------------------------------------------

        Private Function EmitExprList(ctx As FunctionContext, list As List(Of ExprNode)) As IRValue
            Dim last As IRValue = Nothing
            For Each expr In list
                If ctx.BlockTerminated Then Exit For
                last = EmitExpr(ctx, expr)
            Next
            Return last
        End Function

        Private Function EmitExpr(ctx As FunctionContext, expr As ExprNode) As IRValue
            Dim t = TypeOfExpr(expr)

            Dim il = TryCast(expr, IntegerLiteralExprNode)
            If il IsNot Nothing Then
                If t.IsRat Then
                    Dim ilText = il.Value.ToString(CultureInfo.InvariantCulture)
                    Return CallRuntime(ctx, "axm_rat_from_str", IRType.I64,
                                       New IRGlobalRef(GetStringGlobal(ilText), IRType.Ptr))
                End If
                If IsBigIntType(t) Then
                    Dim litText = il.Value.ToString(CultureInfo.InvariantCulture)
                    Return CallRuntime(ctx, "axm_int_from_str", IRType.I64,
                                       New IRGlobalRef(GetStringGlobal(litText), IRType.Ptr))
                End If
                Return New IRConstant(t.IRType, il.Value.ToString(CultureInfo.InvariantCulture))
            End If

            Dim dl = TryCast(expr, DecimalLiteralExprNode)
            If dl IsNot Nothing Then
                If t.IsRat Then
                    Return CallRuntime(ctx, "axm_rat_from_str", IRType.I64,
                                       New IRGlobalRef(GetStringGlobal(dl.RawText), IRType.Ptr))
                End If
                Return FloatConstant(dl.Value, t.IRType)
            End If

            Dim sl = TryCast(expr, StringLiteralExprNode)
            If sl IsNot Nothing Then
                Return New IRGlobalRef(GetStringGlobal(sl.Value), IRType.Ptr)
            End If

            Dim bl = TryCast(expr, BoolLiteralExprNode)
            If bl IsNot Nothing Then
                Return IRConstant.Bool(bl.Value)
            End If

            Dim cl = TryCast(expr, CharLiteralExprNode)
            If cl IsNot Nothing Then
                Return IRConstant.Int(cl.CodePoint, 32)
            End If

            If TypeOf expr Is UnitLiteralExprNode Then Return Nothing

            Dim name = TryCast(expr, NameExprNode)
            If name IsNot Nothing Then Return EmitStdNameExpr(ctx, name)

            Dim fnExpr = TryCast(expr, FnExprNode)
            If fnExpr IsNot Nothing Then Return EmitFnExpr(ctx, fnExpr)

            Dim vecLit = TryCast(expr, VecLiteralExprNode)
            If vecLit IsNot Nothing Then Return EmitVecLiteral(ctx, vecLit)

            Dim mapLit = TryCast(expr, MapLiteralExprNode)
            If mapLit IsNot Nothing Then Return EmitMapLiteral(ctx, mapLit)

            Dim setLit = TryCast(expr, SetLiteralExprNode)
            If setLit IsNot Nothing Then Return EmitSetLiteral(ctx, setLit)

            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr IsNot Nothing Then Return EmitCallExpr(ctx, callExpr)

            Dim ifExpr = TryCast(expr, IfExprNode)
            If ifExpr IsNot Nothing Then Return EmitIf(ctx, ifExpr)

            Dim whenExpr = TryCast(expr, WhenExprNode)
            If whenExpr IsNot Nothing Then Return EmitWhen(ctx, whenExpr)

            Dim doExpr = TryCast(expr, DoExprNode)
            If doExpr IsNot Nothing Then Return EmitDo(ctx, doExpr)

            Dim blockExpr = TryCast(expr, BlockExprNode)
            If blockExpr IsNot Nothing Then Return EmitBlock(ctx, blockExpr)

            Dim returnFromExpr = TryCast(expr, ReturnFromExprNode)
            If returnFromExpr IsNot Nothing Then Return EmitReturnFrom(ctx, returnFromExpr)

            Dim trapExpr = TryCast(expr, TrapExprNode)
            If trapExpr IsNot Nothing Then Return EmitTrap(ctx, trapExpr)

            Dim letExpr = TryCast(expr, LetExprNode)
            If letExpr IsNot Nothing Then Return EmitLet(ctx, letExpr)

            Dim loopExpr = TryCast(expr, LoopExprNode)
            If loopExpr IsNot Nothing Then Return EmitLoop(ctx, loopExpr)

            Dim recurExpr = TryCast(expr, RecurExprNode)
            If recurExpr IsNot Nothing Then Return EmitRecur(ctx, recurExpr)

            Dim forExpr = TryCast(expr, ForExprNode)
            If forExpr IsNot Nothing Then Return EmitFor(ctx, forExpr)

            Dim forCollect = TryCast(expr, ForCollectExprNode)
            If forCollect IsNot Nothing Then Return EmitForCollect(ctx, forCollect)

            Dim whileExpr = TryCast(expr, WhileExprNode)
            If whileExpr IsNot Nothing Then Return EmitWhile(ctx, whileExpr)

            Dim matchExpr = TryCast(expr, MatchExprNode)
            If matchExpr IsNot Nothing Then Return EmitMatchExpr(ctx, matchExpr)

            Dim condExpr = TryCast(expr, CondExprNode)
            If condExpr IsNot Nothing Then Return EmitCond(ctx, condExpr)

            Dim logical = TryCast(expr, LogicalExprNode)
            If logical IsNot Nothing Then Return EmitLogical(ctx, logical)

            Dim atExpr = TryCast(expr, AtExprNode)
            If atExpr IsNot Nothing Then Return EmitAtExpression(ctx, atExpr)

            Dim setExpr = TryCast(expr, SetExprNode)
            If setExpr IsNot Nothing Then Return EmitSetExpression(ctx, setExpr)

            Fail(expr.Span, DiagnosticCodes.IRUnsupported, "expression '" & expr.GetType().Name & "' is not supported by the LLVM backend", Nothing)
            Return Nothing
        End Function

        Private Function EmitNameExpr(ctx As FunctionContext, expr As NameExprNode) As IRValue
            Dim slot = ctx.LookupVariable(expr.Text)
            If slot IsNot Nothing Then
                Return EmitLoad(ctx, slot.Slot, slot.ValueType.IRType)
            End If
            Dim g As GlobalBinding = Nothing
            If _globals.TryGetValue(expr.Text, g) Then
                Return EmitLoad(ctx, New IRGlobalRef(g.IRName), g.ValueType.IRType)
            End If
            Fail(expr.Span, DiagnosticCodes.IRUndefinedName, "undefined variable '" & expr.Text & "'", Nothing)
            Return Nothing
        End Function

        Private Function EvalArgs(ctx As FunctionContext, callExpr As CallExprNode) As List(Of IRValue)
            Return EvalArgs(ctx, CType(callExpr.Arguments, IEnumerable(Of ExprNode)))
        End Function

        Private Function EvalArgs(ctx As FunctionContext, argNodes As IEnumerable(Of ExprNode)) As List(Of IRValue)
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

        Private Function EmitCallExpr(ctx As FunctionContext, callExpr As CallExprNode) As IRValue
            Dim polyClone As FnExprNode = Nothing
            If _polyCallClones.TryGetValue(callExpr, polyClone) Then
                Dim closurePoly = EmitFnExpr(ctx, polyClone)
                Dim fnTypePoly = TypeOfExpr(polyClone)
                Dim argValsPoly = EvalArgs(ctx, callExpr)
                Return EmitClosureCall(ctx, closurePoly, fnTypePoly, argValsPoly)
            End If
            Dim fieldCallee = TryCast(callExpr.Callee, NameExprNode)
            If fieldCallee IsNot Nothing AndAlso fieldCallee.Kind = IdentifierKind.FieldAccessor AndAlso fieldCallee.Text.Length > 1 Then
                Dim fieldName = fieldCallee.Text.Substring(1)
                Dim recvType = TypeOfExpr(callExpr.Arguments(0))
                If recvType.IsData Then
                    Dim dataIdx As Integer = -1
                    Dim fieldT As AxType = Nothing
                    Dim uniformOk = True
                    For Each dc In recvType.DataConstructors
                        Dim thisIdx = -1
                        For fi As Integer = 0 To dc.FieldNames.Count - 1
                            If String.Equals(dc.FieldNames(fi), fieldName, StringComparison.Ordinal) Then
                                thisIdx = fi
                                fieldT = dc.FieldTypes(fi)
                            End If
                        Next
                        If thisIdx < 0 Then
                            uniformOk = False
                        ElseIf dataIdx < 0 Then
                            dataIdx = thisIdx
                        ElseIf dataIdx <> thisIdx Then
                            uniformOk = False
                        End If
                    Next
                    If Not uniformOk OrElse dataIdx < 0 Then
                        Fail(callExpr.Span, DiagnosticCodes.IRUnsupported, "field access '." & fieldName & "' on data '" & recvType.Describe() & "' is not supported when the field is absent or at different positions in some constructors", "use match to destructure the data value")
                    End If
                    Dim recvD = EmitExpr(ctx, callExpr.Arguments(0))
                    Dim wordD = CallRuntime(ctx, "axm_tuple_get", IRType.I64, recvD, IRConstant.Int(dataIdx + 1, 64))
                    Return EmitFromWord(ctx, wordD, fieldT)
                End If
                Dim idx = recvType.FieldIndex(fieldName)
                If idx < 0 Then
                    Fail(callExpr.Span, DiagnosticCodes.IRTypeMismatch, "record '" & recvType.RecordName & "' has no field '" & fieldName & "'", Nothing)
                End If
                Dim recvValue = EmitExpr(ctx, callExpr.Arguments(0))
                Dim word = CallRuntime(ctx, "axm_tuple_get", IRType.I64, recvValue, IRConstant.Int(idx, 64))
                Return EmitFromWord(ctx, word, recvType.TupleElements(idx))
            End If
            Dim name = DirectCastName(callExpr.Callee)
            If name Is Nothing Then
                Dim ctorName = ConstructorCallName(callExpr.Callee)
                If ctorName IsNot Nothing Then
                    Return EmitStdConstructorCall(ctx, ctorName, callExpr)
                End If
                Dim fnType = TypeOfExpr(callExpr.Callee)
                If Not fnType.IsFunction Then
                    Fail(callExpr.Span, DiagnosticCodes.IRUnsupported, "call target is not a function", Nothing)
                End If
                Dim closure = EmitExpr(ctx, callExpr.Callee)
                Dim argVals = EvalArgs(ctx, callExpr)
                Return EmitClosureCall(ctx, closure, fnType, argVals)
            End If

            Dim localFnSlot = ctx.LookupVariable(name)
            If localFnSlot IsNot Nothing AndAlso localFnSlot.ValueType.IsFunction Then
                Dim closure = EmitLoad(ctx, localFnSlot.Slot, IRType.Ptr)
                Dim argVals = EvalArgs(ctx, callExpr)
                Return EmitClosureCall(ctx, closure, localFnSlot.ValueType, argVals)
            End If
            Dim globalFn As GlobalBinding = Nothing
            If _globals.TryGetValue(name, globalFn) AndAlso globalFn.ValueType.IsFunction Then
                Dim closure = EmitLoad(ctx, New IRGlobalRef(globalFn.IRName), IRType.Ptr)
                Dim argVals = EvalArgs(ctx, callExpr)
                Return EmitClosureCall(ctx, closure, globalFn.ValueType, argVals)
            End If

            Dim stdHandled As Boolean = False
            Dim stdValue As IRValue = Nothing
            If TryEmitStdCall(ctx, name, callExpr, stdValue, stdHandled) Then Return stdValue
            If stdHandled Then Return Nothing

            Select Case name
                Case "+", "-", "*"
                    Return EmitArithmetic(ctx, name, callExpr)
                Case "/"
                    Return EmitFloatDivision(ctx, callExpr)
                Case "div", "mod"
                    Return EmitDivMod(ctx, name, callExpr)
                Case "min", "max"
                    Return EmitMinMax(ctx, name, callExpr)
                Case "abs", "neg"
                    Return EmitUnaryNumeric(ctx, name, callExpr)
                Case "=", "!=", "<", "<=", ">", ">="
                    Return EmitComparison(ctx, name, callExpr)
                Case "not", "xor"
                    Return EmitBooleanBuiltin(ctx, name, callExpr)
                Case "toF64"
                    Return EmitToF64(ctx, callExpr)
                Case "toInt"
                    Return EmitToInt(ctx, callExpr)
                Case "even?", "odd?"
                    Return EmitParity(ctx, name, callExpr)
                Case "println", "print"
                    Return EmitPrintCall(ctx, name, callExpr)
                Case "read_int"
                    Return EmitRuntimeCall(ctx, RtReadInt, IRType.I64)
                Case "panic"
                    EmitExpr(ctx, callExpr.Arguments(0))
                    EmitRuntimeCall(ctx, "abort", IRType.Void)
                    EmitRawUnreachable(ctx)
                    Return Nothing
                Case "assert!"
                    Return EmitAssert(ctx, callExpr)
            End Select

            Dim simdValue As IRValue = Nothing
            If TryEmitSimdCall(ctx, name, callExpr, simdValue) Then Return simdValue

            Dim sig As FunctionSignature = Nothing
            If Not _functions.TryGetValue(name, sig) Then
                Fail(callExpr.Span, DiagnosticCodes.IRUndefinedName, "undefined function '" & name & "'", Nothing)
            End If
            Dim args = EvalArgs(ctx, callExpr)
            Dim result = EmitCall(ctx, sig.ReturnType.IRType, New IRGlobalRef(sig.IRName), args)
            If sig.ReturnType.IsVoid Then Return Nothing
            Return result
        End Function

        Private Function EmitArithmetic(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim argType = TypeOfExpr(callExpr.Arguments(0))
            Dim irT = argType.IRType
            Dim isFloat = argType.IsFloatLane
            Dim resType = TypeOfExpr(callExpr)

            If resType.IsRat OrElse argType.IsRat Then
                If name = "-" AndAlso args.Count = 1 Then
                    Return CallRuntime(ctx, "axm_rat_neg", IRType.I64, EmitToRatHandle(ctx, args(0), argType))
                End If
                Dim accRat = EmitToRatHandle(ctx, args(0), argType)
                For i As Integer = 1 To args.Count - 1
                    Dim fn = If(name = "+", "axm_rat_add", If(name = "-", "axm_rat_sub", "axm_rat_mul"))
                    Dim ri = EmitToRatHandle(ctx, args(i), TypeOfExpr(callExpr.Arguments(i)))
                    accRat = CallRuntime(ctx, fn, IRType.I64, accRat, ri)
                Next
                Return accRat
            End If

            If IsBigIntType(argType) Then
                If name = "-" AndAlso args.Count = 1 Then
                    Return CallRuntime(ctx, "axm_int_neg", IRType.I64, args(0))
                End If
                Dim accBig As IRValue = args(0)
                For i As Integer = 1 To args.Count - 1
                    Dim fn = If(name = "+", "axm_int_add", If(name = "-", "axm_int_sub", "axm_int_mul"))
                    accBig = CallRuntime(ctx, fn, IRType.I64, accBig, args(i))
                Next
                Return accBig
            End If

            If argType.IsFixedWidthInteger Then
                If name = "-" AndAlso args.Count = 1 Then
                    Return EmitFixedCheckedUnary(ctx, "neg", args(0), argType)
                End If
                Dim accFixed As IRValue = args(0)
                For i As Integer = 1 To args.Count - 1
                    accFixed = EmitFixedCheckedBinary(ctx, name, accFixed, args(i), argType)
                Next
                Return accFixed
            End If

            If name = "-" AndAlso args.Count = 1 Then
                If argType.IsVector Then
                    Return EmitBinary(ctx, If(isFloat, IRBinaryOp.FSub, IRBinaryOp.[Sub]), IRConstant.Zero(irT), args(0), irT)
                End If
                If isFloat Then
                    Return EmitBinary(ctx, IRBinaryOp.FSub, FloatConstant(0.0, irT), args(0), irT)
                Else
                    Return EmitBinary(ctx, IRBinaryOp.[Sub], IRConstant.Int(0, irT.BitWidth), args(0), irT)
                End If
            End If

            Dim acc As IRValue = args(0)
            For i As Integer = 1 To args.Count - 1
                Dim op As IRBinaryOp
                Select Case name
                    Case "+"
                        op = If(isFloat, IRBinaryOp.FAdd, IRBinaryOp.[Add])
                    Case "-"
                        op = If(isFloat, IRBinaryOp.FSub, IRBinaryOp.[Sub])
                    Case Else
                        op = If(isFloat, IRBinaryOp.FMul, IRBinaryOp.Mul)
                End Select
                acc = EmitBinary(ctx, op, acc, args(i), irT)
            Next
            Return acc
        End Function

        Private Function CanonicalI64(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If t.IRType.BitWidth = 64 Then Return value
            Dim op = If(t.IsUnsignedInteger, IRCastOp.ZExt, IRCastOp.SExt)
            Return EmitCast(ctx, op, value, t.IRType, IRType.I64)
        End Function

        Private Function FromCanonicalI64(ctx As FunctionContext, value As IRValue, t As AxType) As IRValue
            If t.IRType.BitWidth = 64 Then Return value
            Return EmitCast(ctx, IRCastOp.Trunc, value, IRType.I64, t.IRType)
        End Function

        Private Function EmitFixedCheckedBinary(ctx As FunctionContext, name As String, a As IRValue, b As IRValue, t As AxType) As IRValue
            Dim helper As String
            If t.IsUnsignedInteger Then
                Select Case name
                    Case "+" : helper = "axm_chk_add_u"
                    Case "-" : helper = "axm_chk_sub_u"
                    Case Else : helper = "axm_chk_mul_u"
                End Select
            Else
                Select Case name
                    Case "+" : helper = "axm_chk_add_s"
                    Case "-" : helper = "axm_chk_sub_s"
                    Case Else : helper = "axm_chk_mul_s"
                End Select
            End If
            Dim a64 = CanonicalI64(ctx, a, t)
            Dim b64 = CanonicalI64(ctx, b, t)
            Dim bits = IRConstant.Int(t.IRType.BitWidth, 64)
            Dim res = CallRuntime(ctx, helper, IRType.I64, a64, b64, bits)
            Return FromCanonicalI64(ctx, res, t)
        End Function

        Private Function EmitFixedCheckedUnary(ctx As FunctionContext, name As String, a As IRValue, t As AxType) As IRValue
            Dim helper As String
            If name = "abs" Then
                helper = If(t.IsUnsignedInteger, "axm_chk_abs_u", "axm_chk_abs_s")
            Else
                helper = If(t.IsUnsignedInteger, "axm_chk_neg_u", "axm_chk_neg_s")
            End If
            Dim a64 = CanonicalI64(ctx, a, t)
            Dim res As IRValue
            If name = "abs" AndAlso t.IsUnsignedInteger Then
                res = CallRuntime(ctx, helper, IRType.I64, a64)
            Else
                res = CallRuntime(ctx, helper, IRType.I64, a64, IRConstant.Int(t.IRType.BitWidth, 64))
            End If
            Return FromCanonicalI64(ctx, res, t)
        End Function

        Private Function EmitFloatDivision(ctx As FunctionContext, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim argType = TypeOfExpr(callExpr.Arguments(0))
            Dim resType = TypeOfExpr(callExpr)
            If resType.IsRat Then
                Dim ra = EmitToRatHandle(ctx, args(0), TypeOfExpr(callExpr.Arguments(0)))
                Dim rb = EmitToRatHandle(ctx, args(1), TypeOfExpr(callExpr.Arguments(1)))
                Return CallRuntime(ctx, "axm_rat_div", IRType.I64, ra, rb)
            End If
            Return EmitBinary(ctx, IRBinaryOp.FDiv, args(0), args(1), argType.IRType)
        End Function

        Private Function EmitDivMod(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim argType = TypeOfExpr(callExpr.Arguments(0))
            If IsBigIntType(argType) Then
                Dim fn = If(String.Equals(name, "div", StringComparison.Ordinal), "axm_int_div", "axm_int_mod")
                Return CallRuntime(ctx, fn, IRType.I64, args(0), args(1))
            End If
            If argType.IsFixedWidthInteger AndAlso argType.IsUnsignedInteger Then
                Dim zero = IRConstant.Int(0, argType.IRType.BitWidth)
                EmitTrapIf(ctx, EmitCompare(ctx, IRCompareOp.EQ, args(1), zero, argType.IRType),
                           DiagnosticCodes.DivisionByZeroTrap, "division by zero")
                Dim op = If(String.Equals(name, "div", StringComparison.Ordinal), IRBinaryOp.UDiv, IRBinaryOp.URem)
                Return EmitBinary(ctx, op, args(0), args(1), argType.IRType)
            End If
            Dim irT = argType.IRType
            If argType.IsFixedWidthInteger Then
                Dim minConst As Long
                If argType.IRType.BitWidth = 64 Then
                    minConst = Long.MinValue
                Else
                    minConst = -CLng(1) << (argType.IRType.BitWidth - 1)
                End If
                Dim minVal = IRConstant.Int(minConst, irT.BitWidth)
                Dim negOne = IRConstant.Int(-1, irT.BitWidth)
                Dim isMin = EmitCompare(ctx, IRCompareOp.EQ, args(0), minVal, irT)
                Dim isNegOne = EmitCompare(ctx, IRCompareOp.EQ, args(1), negOne, irT)
                Dim both = EmitBinary(ctx, IRBinaryOp.[And], isMin, isNegOne, IRType.I1)
                EmitTrapIf(ctx, both, DiagnosticCodes.OverflowTrap, "integer overflow")
            End If
            Return EmitEuclidean(ctx, args(0), args(1), irT, String.Equals(name, "div", StringComparison.Ordinal))
        End Function

        Private Function EmitEuclidean(ctx As FunctionContext, a As IRValue, b As IRValue, irT As IRType, wantDiv As Boolean) As IRValue
            Dim zero = IRConstant.Int(0, irT.BitWidth)
            Dim divisorIsZero = EmitCompare(ctx, IRCompareOp.EQ, b, zero, irT)
            EmitTrapIf(ctx, divisorIsZero, DiagnosticCodes.DivisionByZeroTrap, "division by zero")
            Dim remVal = EmitBinary(ctx, IRBinaryOp.SRem, a, b, irT)
            Dim bNeg = EmitCompare(ctx, IRCompareOp.SLT, b, zero, irT)
            Dim negB = EmitBinary(ctx, IRBinaryOp.[Sub], zero, b, irT)
            Dim absB = EmitSelect(ctx, bNeg, negB, b, irT)
            Dim remNeg = EmitCompare(ctx, IRCompareOp.SLT, remVal, zero, irT)
            Dim remPlus = EmitBinary(ctx, IRBinaryOp.[Add], remVal, absB, irT)
            Dim modVal = EmitSelect(ctx, remNeg, remPlus, remVal, irT)
            If Not wantDiv Then Return modVal
            Dim diff = EmitBinary(ctx, IRBinaryOp.[Sub], a, modVal, irT)
            Return EmitBinary(ctx, IRBinaryOp.SDiv, diff, b, irT)
        End Function

        Private Function EmitMinMax(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim argType = TypeOfExpr(callExpr.Arguments(0))
            Dim irT = argType.IRType
            Dim acc As IRValue = args(0)
            If argType.IsRat OrElse TypeOfExpr(callExpr).IsRat Then
                Dim rfn = If(name = "min", "axm_rat_min", "axm_rat_max")
                Dim accRat = EmitToRatHandle(ctx, acc, argType)
                For i As Integer = 1 To args.Count - 1
                    accRat = CallRuntime(ctx, rfn, IRType.I64, accRat, EmitToRatHandle(ctx, args(i), TypeOfExpr(callExpr.Arguments(i))))
                Next
                Return accRat
            End If
            If IsBigIntType(argType) Then
                Dim fn = If(name = "min", "axm_int_min", "axm_int_max")
                For i As Integer = 1 To args.Count - 1
                    acc = CallRuntime(ctx, fn, IRType.I64, acc, args(i))
                Next
                Return acc
            End If
            For i As Integer = 1 To args.Count - 1
                If argType.IsVector Then
                    Dim op As IRCompareOp
                    If argType.IsFloatLane Then
                        op = If(name = "min", IRCompareOp.OLT, IRCompareOp.OGT)
                    Else
                        op = If(name = "min", IRCompareOp.SLT, IRCompareOp.SGT)
                    End If
                    Dim cmp = EmitCompare(ctx, op, acc, args(i), irT)
                    acc = EmitSelect(ctx, cmp, acc, args(i), irT)
                ElseIf argType.IsFloat Then
                    ' prelude min/max use cmp (total_cmp for F64), deterministic for NaN
                    Dim ord = EmitCompareValues(ctx, acc, args(i), argType)
                    Dim targetTag = If(name = "min", 0, 2)
                    Dim pickAcc = EmitCompare(ctx, IRCompareOp.EQ, ord, IRConstant.Int(targetTag, 32), irT.I32)
                    acc = EmitSelect(ctx, pickAcc, acc, args(i), irT)
                Else
                    Dim op = If(name = "min", IRCompareOp.SLT, IRCompareOp.SGT)
                    Dim cmp = EmitCompare(ctx, op, acc, args(i), irT)
                    acc = EmitSelect(ctx, cmp, acc, args(i), irT)
                End If
            Next
            Return acc
        End Function

        Private Function EmitUnaryNumeric(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim argType = TypeOfExpr(callExpr.Arguments(0))
            Dim irT = argType.IRType
            Dim x = args(0)
            Dim isFloat = argType.IsFloatLane
            If argType.IsRat Then
                Return CallRuntime(ctx, If(name = "neg", "axm_rat_neg", "axm_rat_abs"), IRType.I64, x)
            End If
            If IsBigIntType(argType) Then
                Return CallRuntime(ctx, If(name = "neg", "axm_int_neg", "axm_int_abs"), IRType.I64, x)
            End If
            If argType.IsFixedWidthInteger AndAlso Not argType.IsVector Then
                Return EmitFixedCheckedUnary(ctx, name, x, argType)
            End If
            Dim zero As IRValue
            If argType.IsVector Then
                zero = IRConstant.Zero(irT)
            ElseIf isFloat Then
                zero = FloatConstant(0.0, irT)
            Else
                zero = IRConstant.Int(0, irT.BitWidth)
            End If
            Dim isNeg As IRCompareOp = If(isFloat, IRCompareOp.OLT, IRCompareOp.SLT)
            If name = "neg" Then
                Return EmitBinary(ctx, If(isFloat, IRBinaryOp.FSub, IRBinaryOp.[Sub]), zero, x, irT)
            End If
            Dim cmp = EmitCompare(ctx, isNeg, x, zero, irT)
            Dim negX = EmitBinary(ctx, If(isFloat, IRBinaryOp.FSub, IRBinaryOp.[Sub]), zero, x, irT)
            Return EmitSelect(ctx, cmp, negX, x, irT)
        End Function

        Private Function EmitComparison(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim argType = TypeOfExpr(callExpr.Arguments(0))
            Dim irT = argType.IRType
            If Not argType.IsVector AndAlso callExpr.Arguments.Any(Function(a) TypeOfExpr(a).IsRat) Then
                For ai As Integer = 0 To args.Count - 1
                    args(ai) = EmitToRatHandle(ctx, args(ai), TypeOfExpr(callExpr.Arguments(ai)))
                Next
                argType = AxType.RatType
                irT = argType.IRType
            End If
            If argType.IsVector Then
                Dim op = MapCompareOp(name, argType)
                Return EmitCompare(ctx, op, args(0), args(1), irT)
            End If
            Dim result As IRValue = Nothing
            For i As Integer = 0 To args.Count - 2
                Dim cmp As IRValue
                If name = "=" Then
                    cmp = EmitEqualValues(ctx, args(i), args(i + 1), argType)
                ElseIf name = "!=" Then
                    Dim eq = EmitEqualValues(ctx, args(i), args(i + 1), argType)
                    cmp = EmitBinary(ctx, IRBinaryOp.Xor, eq, IRConstant.Bool(True), irT.I1)
                Else
                    cmp = EmitOrderComparison(ctx, name, args(i), args(i + 1), argType)
                End If
                If result Is Nothing Then
                    result = cmp
                Else
                    result = EmitBinary(ctx, IRBinaryOp.[And], result, cmp, irT.I1)
                End If
            Next
            Return result
        End Function

        Private Function MapCompareOp(name As String, argType As AxType) As IRCompareOp
            If argType.IsFloatLane Then
                Select Case name
                    Case "=" : Return IRCompareOp.OEQ
                    Case "!=" : Return IRCompareOp.UNE
                    Case "<" : Return IRCompareOp.OLT
                    Case "<=" : Return IRCompareOp.OLE
                    Case ">" : Return IRCompareOp.OGT
                    Case Else : Return IRCompareOp.OGE
                End Select
            End If
            Select Case name
                Case "=" : Return IRCompareOp.EQ
                Case "!=" : Return IRCompareOp.NE
                Case "<" : Return IRCompareOp.SLT
                Case "<=" : Return IRCompareOp.SLE
                Case ">" : Return IRCompareOp.SGT
                Case Else : Return IRCompareOp.SGE
            End Select
        End Function

        Private Function EmitBooleanBuiltin(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            If name = "not" Then
                Return EmitBinary(ctx, IRBinaryOp.[Xor], args(0), IRConstant.Bool(True), IRType.I1)
            End If
            Return EmitBinary(ctx, IRBinaryOp.[Xor], args(0), args(1), IRType.I1)
        End Function

        Private Function EmitToF64(ctx As FunctionContext, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim src = TypeOfExpr(callExpr.Arguments(0))
            If src.IsVector Then
                Return EmitSimdToFloat64(ctx, src, args(0))
            End If
            If src.IsRat Then
                Return CallRuntime(ctx, "axm_rat_to_f64", IRType.Double, args(0))
            End If
            If IsBigIntType(src) Then
                Return CallRuntime(ctx, "axm_int_to_f64", IRType.Double, args(0))
            End If
            If src.IsInteger Then
                Dim convOp = If(src.IsUnsignedInteger, IRCastOp.UIToFP, IRCastOp.SIToFP)
                Return EmitCast(ctx, convOp, args(0), src.IRType, IRType.Double)
            End If
            If src.IsFloat AndAlso src.IRType.Kind = IRTypeKind.Float32 Then
                Return EmitCast(ctx, IRCastOp.FPExt, args(0), src.IRType, IRType.Double)
            End If
            Return args(0)
        End Function

        Private Function EmitToInt(ctx As FunctionContext, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim src = TypeOfExpr(callExpr.Arguments(0))
            Dim intType = AxType.IntegerType(IRType.I64, "Int")
            If src.IsRat Then
                Return CallRuntime(ctx, "axm_rat_trunc", IRType.I64, args(0))
            End If
            If IsBigIntType(src) Then
                Return args(0)
            End If
            If src.IsFloat Then
                Dim d = args(0)
                If src.IRType.Kind = IRTypeKind.Float32 Then
                    d = EmitCast(ctx, IRCastOp.FPExt, args(0), IRType.Float, IRType.Double)
                End If
                Dim raw = CallRuntime(ctx, "axm_f64_to_i64", IRType.I64, d)
                Return EmitFromI64Value(ctx, raw, intType)
            End If
            If src.IsInteger Then
                Dim raw = EmitToI64Value(ctx, args(0), src)
                Return EmitFromI64Value(ctx, raw, intType)
            End If
            Return EmitFromI64Value(ctx, args(0), intType)
        End Function

        Private Function EmitParity(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            Dim args = EvalArgs(ctx, callExpr)
            Dim argType = TypeOfExpr(callExpr.Arguments(0))
            If IsBigIntType(argType) Then
                Dim even = CallRuntime(ctx, "axm_int_is_even", IRType.I64, args(0))
                Dim isEven = EmitCompare(ctx, IRCompareOp.NE, even, IRConstant.Int(0, 64), IRType.I64)
                If name = "even?" Then Return isEven
                Return EmitBinary(ctx, IRBinaryOp.[Xor], isEven, IRConstant.Bool(True), IRType.I1)
            End If
            Dim irT = argType.IRType
            Dim low = EmitBinary(ctx, IRBinaryOp.[And], args(0), IRConstant.Int(1, irT.BitWidth), irT)
            Dim op = If(name = "even?", IRCompareOp.EQ, IRCompareOp.NE)
            Return EmitCompare(ctx, op, low, IRConstant.Int(0, irT.BitWidth), irT)
        End Function

        Private Function EmitPrintCall(ctx As FunctionContext, name As String, callExpr As CallExprNode) As IRValue
            If callExpr.Arguments.Count = 1 Then
                Dim v = EmitExpr(ctx, callExpr.Arguments(0))
                Dim argType = TypeOfExpr(callExpr.Arguments(0))
                EmitPrintValue(ctx, v, argType)
            End If
            If String.Equals(name, "println", StringComparison.Ordinal) Then
                EmitRuntimeCall(ctx, "putchar", IRType.I32, IRConstant.Int(10, 32))
            End If
            Return Nothing
        End Function

        Private Sub EmitPrintValue(ctx As FunctionContext, value As IRValue, argType As AxType)
            If argType.IsRat Then
                CallRuntimeVoid(ctx, "axm_rat_print", value)
                Return
            End If
            If IsBigIntType(argType) Then
                CallRuntimeVoid(ctx, "axm_int_print", value)
                Return
            End If
            If argType.IsInteger Then
                Dim asI64 As IRValue = value
                If argType.IRType.BitWidth < 64 Then
                    asI64 = EmitCast(ctx, IRCastOp.SExt, value, argType.IRType, IRType.I64)
                ElseIf argType.IRType.BitWidth > 64 Then
                    asI64 = EmitCast(ctx, IRCastOp.Trunc, value, argType.IRType, IRType.I64)
                End If
                EmitRuntimeCall(ctx, RtPrintI64, IRType.Void, asI64)
            ElseIf argType.IsBool Then
                EmitRuntimeCall(ctx, RtPrintBool, IRType.Void, value)
            ElseIf argType.IsStr Then
                EmitRuntimeCall(ctx, RtPrintStr, IRType.Void, value)
            Else
                Fail(New SourceSpan(New SourcePosition(1, 1, 0), New SourcePosition(1, 1, 0)), DiagnosticCodes.IRUnsupported, "printing this value type is not supported by the LLVM backend", Nothing)
            End If
        End Sub

        Private Sub EmitTrapIf(ctx As FunctionContext, condition As IRValue, code As String, message As String)
            Dim contBlock = NewBlock(ctx, "trap_ok")
            Dim trapBlock = NewBlock(ctx, "trap_hit")
            EmitCondBr(ctx, condition, trapBlock.Label, contBlock.Label)
            SwitchBlock(ctx, trapBlock)
            CallRuntimeVoid(ctx, "axm_trap_code",
                            New IRGlobalRef(GetStringGlobal(code), IRType.Ptr),
                            New IRGlobalRef(GetStringGlobal(message), IRType.Ptr))
            EmitRawUnreachable(ctx)
            SwitchBlock(ctx, contBlock)
        End Sub

        Private Function EmitAssert(ctx As FunctionContext, callExpr As CallExprNode) As IRValue
            Dim cond = EmitExpr(ctx, callExpr.Arguments(0))
            Dim contBlock = NewBlock(ctx, "assert_ok")
            Dim failBlock = NewBlock(ctx, "assert_fail")
            EmitCondBr(ctx, cond, contBlock.Label, failBlock.Label)
            SwitchBlock(ctx, failBlock)
            EmitRuntimeCall(ctx, "abort", IRType.Void)
            EmitRawUnreachable(ctx)
            SwitchBlock(ctx, contBlock)
            Return Nothing
        End Function

        Private Function EmitIf(ctx As FunctionContext, expr As IfExprNode) As IRValue
            Dim condVal = EmitExpr(ctx, expr.Condition)
            Dim resType = TypeOfExpr(expr)
            Dim resultSlot As IRRegister = Nothing
            If Not resType.IsVoid Then resultSlot = EmitAlloca(ctx, resType.IRType, "ifr")

            Dim thenBlock = NewBlock(ctx, "then")
            Dim elseBlock = NewBlock(ctx, "else")
            Dim mergeBlock = NewBlock(ctx, "ifend")
            EmitCondBr(ctx, condVal, thenBlock.Label, elseBlock.Label)

            SwitchBlock(ctx, thenBlock)
            Dim thenValue = EmitExpr(ctx, expr.ThenBranch)
            If Not ctx.BlockTerminated Then
                If resultSlot IsNot Nothing Then EmitStore(ctx, resultSlot, resType.IRType, thenValue)
                EmitBr(ctx, mergeBlock.Label)
            End If

            SwitchBlock(ctx, elseBlock)
            Dim elseValue = EmitExpr(ctx, expr.ElseBranch)
            If Not ctx.BlockTerminated Then
                If resultSlot IsNot Nothing Then EmitStore(ctx, resultSlot, resType.IRType, elseValue)
                EmitBr(ctx, mergeBlock.Label)
            End If

            SwitchBlock(ctx, mergeBlock)
            If resType.IsBottom Then
                EmitRawUnreachable(ctx)
                Return Nothing
            End If
            If resultSlot IsNot Nothing Then Return EmitLoad(ctx, resultSlot, resType.IRType)
            Return Nothing
        End Function

        Private Function EmitWhen(ctx As FunctionContext, expr As WhenExprNode) As IRValue
            Dim condVal = EmitExpr(ctx, expr.Condition)
            Dim thenBlock = NewBlock(ctx, "when_then")
            Dim mergeBlock = NewBlock(ctx, "when_end")
            EmitCondBr(ctx, condVal, thenBlock.Label, mergeBlock.Label)
            SwitchBlock(ctx, thenBlock)
            EmitExprList(ctx, expr.Body)
            If Not ctx.BlockTerminated Then EmitBr(ctx, mergeBlock.Label)
            SwitchBlock(ctx, mergeBlock)
            Return Nothing
        End Function

        Private Function EmitWhile(ctx As FunctionContext, expr As WhileExprNode) As IRValue
            Dim condBlock = NewBlock(ctx, "while_cond")
            Dim bodyBlock = NewBlock(ctx, "while_body")
            Dim exitBlock = NewBlock(ctx, "while_exit")
            EmitBr(ctx, condBlock.Label)

            SwitchBlock(ctx, condBlock)
            Dim condVal = EmitExpr(ctx, expr.Condition)
            EmitCondBr(ctx, condVal, bodyBlock.Label, exitBlock.Label)

            SwitchBlock(ctx, bodyBlock)
            EmitExprList(ctx, expr.Body)
            If Not ctx.BlockTerminated Then EmitBr(ctx, condBlock.Label)

            SwitchBlock(ctx, exitBlock)
            Return Nothing
        End Function

        Private Function EmitBlock(ctx As FunctionContext, expr As BlockExprNode) As IRValue
            Dim resType = TypeOfExpr(expr)
            Dim resultSlot As IRRegister = Nothing
            If Not resType.IsVoid Then resultSlot = EmitAlloca(ctx, resType.IRType, "blockres")
            Dim exitBlock = NewBlock(ctx, "block_exit")
            Dim blockCtx As New BlockContext With {
                .Label = expr.Label,
                .ExitLabel = exitBlock.Label,
                .ResultSlot = resultSlot,
                .ResultType = resType
            }
            ctx.BlockStack.Push(blockCtx)
            ctx.PushScope()
            Dim bodyValue = EmitExprList(ctx, expr.Body)
            ctx.PopScope()
            ctx.BlockStack.Pop()
            If Not ctx.BlockTerminated Then
                If resultSlot IsNot Nothing Then EmitStore(ctx, resultSlot, resType.IRType, bodyValue)
                EmitBr(ctx, exitBlock.Label)
            End If
            SwitchBlock(ctx, exitBlock)
            If resType.IsBottom Then
                EmitRawUnreachable(ctx)
                Return Nothing
            End If
            If resultSlot IsNot Nothing Then Return EmitLoad(ctx, resultSlot, resType.IRType)
            Return Nothing
        End Function

        Private Function EmitReturnFrom(ctx As FunctionContext, expr As ReturnFromExprNode) As IRValue
            Dim target As BlockContext = Nothing
            For Each bc In ctx.BlockStack
                If String.Equals(bc.Label, expr.Label, StringComparison.Ordinal) Then
                    target = bc
                    Exit For
                End If
            Next
            If target Is Nothing Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported, "return-from has no active block target", "wrap it in a matching (block label ...)")
            End If
            Dim value = EmitExpr(ctx, expr.Value)
            If target.ResultSlot IsNot Nothing Then
                EmitStore(ctx, target.ResultSlot, target.ResultType.IRType, value)
            End If
            EmitBr(ctx, target.ExitLabel)
            Return Nothing
        End Function

        Private Function EmitTrap(ctx As FunctionContext, expr As TrapExprNode) As IRValue
            Dim msg = EmitExpr(ctx, expr.MessageArgs(0))
            If expr.MessageArgs.Count > 1 Then
                Dim sb = CallRuntime(ctx, "axm_sb_new", IRType.Ptr)
                CallRuntimeVoid(ctx, "axm_sb_add_str", sb, msg)
                For i As Integer = 1 To expr.MessageArgs.Count - 1
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, New IRGlobalRef(GetStringGlobal(" "), IRType.Ptr))
                    Dim detail = EmitExpr(ctx, expr.MessageArgs(i))
                    Dim detailStr = EmitValueToStr(ctx, detail, TypeOfExpr(expr.MessageArgs(i)))
                    CallRuntimeVoid(ctx, "axm_sb_add_str", sb, detailStr)
                Next
                msg = CallRuntime(ctx, "axm_sb_finish", IRType.Ptr, sb)
            End If
            CallRuntimeVoid(ctx, "axm_trap_code",
                            New IRGlobalRef(GetStringGlobal(expr.Code), IRType.Ptr), msg)
            EmitRawUnreachable(ctx)
            Return Nothing
        End Function

        Private Function EmitDo(ctx As FunctionContext, expr As DoExprNode) As IRValue
            Return EmitExprList(ctx, expr.Body)
        End Function

        Private Function EmitLet(ctx As FunctionContext, expr As LetExprNode) As IRValue
            ctx.PushScope()
            For Each binding In expr.Bindings
                If Not binding.IsRebind AndAlso binding.TypeAnnotation Is Nothing AndAlso TryGetIdentityLambda(binding.Value) IsNot Nothing Then
                    ' Polymorphic identity let binding is inlined at each call site; no runtime slot is created.
                    Continue For
                End If
                Dim value = EmitExpr(ctx, binding.Value)
                Dim bt = TypeOfExpr(binding.Value)
                Dim slot = EmitAlloca(ctx, bt.IRType, "let")
                EmitStore(ctx, slot, bt.IRType, value)
                ctx.AddVariable(binding.Name, bt, slot)
            Next
            Dim result = EmitExprList(ctx, expr.Body)
            ctx.PopScope()
            Return result
        End Function

        Private Function EmitLoop(ctx As FunctionContext, expr As LoopExprNode) As IRValue
            ctx.PushScope()
            Dim slots As New List(Of VariableSlot)()
            For Each binding In expr.Bindings
                Dim value = EmitExpr(ctx, binding.Value)
                Dim bt = TypeOfExpr(binding.Value)
                Dim slot = EmitAlloca(ctx, bt.IRType, "loopvar")
                EmitStore(ctx, slot, bt.IRType, value)
                ctx.AddVariable(binding.Name, bt, slot)
                slots.Add(New VariableSlot With {.Name = binding.Name, .ValueType = bt, .Slot = slot})
            Next

            Dim headerBlock = NewBlock(ctx, "loop_header")
            Dim loopCtx As New LoopContext With {
                .HeaderLabel = headerBlock.Label,
                .Slots = slots
            }
            ctx.LoopStack.Push(loopCtx)
            EmitBr(ctx, headerBlock.Label)
            SwitchBlock(ctx, headerBlock)

            Dim bodyValue = EmitExprList(ctx, expr.Body)
            ctx.LoopStack.Pop()
            ctx.PopScope()

            Dim resType = TypeOfExpr(expr)
            Dim resultSlot As IRRegister = Nothing
            If Not resType.IsVoid Then resultSlot = EmitAlloca(ctx, resType.IRType, "loopres")

            Dim exitBlock = NewBlock(ctx, "loop_exit")
            If Not ctx.BlockTerminated Then
                If resultSlot IsNot Nothing Then EmitStore(ctx, resultSlot, resType.IRType, bodyValue)
                EmitBr(ctx, exitBlock.Label)
            End If

            SwitchBlock(ctx, exitBlock)
            If resType.IsBottom Then
                EmitRawUnreachable(ctx)
                Return Nothing
            End If
            If resultSlot IsNot Nothing Then Return EmitLoad(ctx, resultSlot, resType.IRType)
            Return Nothing
        End Function

        Private Function EmitRecur(ctx As FunctionContext, expr As RecurExprNode) As IRValue
            If ctx.LoopStack.Count = 0 Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported, "recur is only valid inside loop", Nothing)
            End If
            Dim loopCtx = ctx.LoopStack.Peek()
            Dim args = EvalArgs(ctx, CType(expr.Arguments, IEnumerable(Of ExprNode)))
            If args.Count <> loopCtx.Slots.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "recur argument count mismatch", Nothing)
            End If
            For i As Integer = 0 To args.Count - 1
                Dim slot = loopCtx.Slots(i)
                EmitStore(ctx, slot.Slot, slot.ValueType.IRType, args(i))
            Next
            EmitBr(ctx, loopCtx.HeaderLabel)
            Return Nothing
        End Function

        Private Function EmitFor(ctx As FunctionContext, expr As ForExprNode) As IRValue
            EmitIterableLoop(ctx, expr.Collection, expr.Pattern,
                             Sub()
                                 EmitExprList(ctx, expr.Body)
                             End Sub)
            Return Nothing
        End Function

        Private Function EmitForCollect(ctx As FunctionContext, expr As ForCollectExprNode) As IRValue
            Dim bodyType = TypeOfExpr(expr.Body)
            Dim result = CallRuntime(ctx, "axm_vec_new", IRType.Ptr, IRConstant.Int(0, 64))
            Dim resSlot = EmitAlloca(ctx, IRType.Ptr, "fc")
            EmitStore(ctx, resSlot, IRType.Ptr, result)
            EmitIterableLoop(ctx, expr.Collection, expr.Pattern,
                             Sub()
                                 Dim val = EmitExpr(ctx, expr.Body)
                                 If val Is Nothing Then Return
                                 Dim w = EmitToWord(ctx, val, bodyType)
                                 Dim vec = EmitLoad(ctx, resSlot, IRType.Ptr)
                                 CallRuntimeVoid(ctx, "axm_vec_push", vec, w)
                             End Sub)
            Return EmitLoad(ctx, resSlot, IRType.Ptr)
        End Function

        Private Function EmitCond(ctx As FunctionContext, expr As CondExprNode) As IRValue
            Dim resType = TypeOfExpr(expr)
            Dim resultSlot As IRRegister = Nothing
            If Not resType.IsVoid Then resultSlot = EmitAlloca(ctx, resType.IRType, "condr")
            Dim mergeBlock = NewBlock(ctx, "cond_end")

            For Each clause In expr.Clauses
                If ctx.BlockTerminated Then Exit For
                Dim condVal = EmitExpr(ctx, clause.Condition)
                Dim thenBlock = NewBlock(ctx, "cond_then")
                Dim nextBlock = NewBlock(ctx, "cond_next")
                EmitCondBr(ctx, condVal, thenBlock.Label, nextBlock.Label)

                SwitchBlock(ctx, thenBlock)
                Dim val = EmitExpr(ctx, clause.Result)
                If Not ctx.BlockTerminated Then
                    If resultSlot IsNot Nothing Then EmitStore(ctx, resultSlot, resType.IRType, val)
                    EmitBr(ctx, mergeBlock.Label)
                End If
                SwitchBlock(ctx, nextBlock)
            Next

            If Not ctx.BlockTerminated Then
                Dim elseVal = EmitExpr(ctx, expr.ElseBody)
                If Not ctx.BlockTerminated Then
                    If resultSlot IsNot Nothing Then EmitStore(ctx, resultSlot, resType.IRType, elseVal)
                    EmitBr(ctx, mergeBlock.Label)
                End If
            End If

            SwitchBlock(ctx, mergeBlock)
            If resType.IsBottom Then
                EmitRawUnreachable(ctx)
                Return Nothing
            End If
            If resultSlot IsNot Nothing Then Return EmitLoad(ctx, resultSlot, resType.IRType)
            Return Nothing
        End Function

        Private Function EmitAt(ctx As FunctionContext, expr As AtExprNode) As IRValue
            Return EmitAtExpression(ctx, expr)
        End Function

        Private Function EmitSet(ctx As FunctionContext, expr As SetExprNode) As IRValue
            Return EmitSetExpression(ctx, expr)
        End Function

        Private Function EmitLogical(ctx As FunctionContext, expr As LogicalExprNode) As IRValue
            If expr.Operands.Count = 0 Then
                Return IRConstant.Bool(expr.LogicalOperator = LogicalOperatorKind.LogicalAnd)
            End If
            If expr.Operands.Count = 1 Then
                Return EmitExpr(ctx, expr.Operands(0))
            End If

            Dim isAnd = expr.LogicalOperator = LogicalOperatorKind.LogicalAnd
            Dim resultSlot = EmitAlloca(ctx, IRType.I1, "logic")
            Dim mergeBlock = NewBlock(ctx, "logic_end")

            For i As Integer = 0 To expr.Operands.Count - 2
                If ctx.BlockTerminated Then Exit For
                Dim val = EmitExpr(ctx, expr.Operands(i))
                Dim nextBlock = NewBlock(ctx, "logic_next")
                Dim shortBlock = NewBlock(ctx, "logic_short")
                If isAnd Then
                    EmitCondBr(ctx, val, nextBlock.Label, shortBlock.Label)
                Else
                    EmitCondBr(ctx, val, shortBlock.Label, nextBlock.Label)
                End If

                SwitchBlock(ctx, shortBlock)
                EmitStore(ctx, resultSlot, IRType.I1, IRConstant.Bool(Not isAnd))
                EmitBr(ctx, mergeBlock.Label)
                SwitchBlock(ctx, nextBlock)
            Next

            If Not ctx.BlockTerminated Then
                Dim lastVal = EmitExpr(ctx, expr.Operands(expr.Operands.Count - 1))
                If Not ctx.BlockTerminated Then
                    EmitStore(ctx, resultSlot, IRType.I1, lastVal)
                    EmitBr(ctx, mergeBlock.Label)
                End If
            End If

            SwitchBlock(ctx, mergeBlock)
            Return EmitLoad(ctx, resultSlot, IRType.I1)
        End Function

    End Class

End Namespace
