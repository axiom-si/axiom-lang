Imports System.Globalization
Imports System.Numerics
Imports Axiom.CodeGen.Annotations
Imports Axiom.CodeGen.Models
Imports Axiom.Diagnostics
Imports Axiom.Project
Imports Axiom.Syntax
Imports Microsoft.VisualBasic.ApplicationServices.Development.VisualStudio.LLVM.IR

Namespace CodeGen

    Friend NotInheritable Class InferBlockContext
        Public Property Label As String
        Public Property ResultType As AxType
        Public Property HasReturnFrom As Boolean
        Public Property LoopDepth As Integer
        Public Property FnDepth As Integer
    End Class

    Friend NotInheritable Class InferScope
        Public ReadOnly Parent As InferScope
        Public ReadOnly Vars As New Dictionary(Of String, AxType)(StringComparer.Ordinal)
        Public ReadOnly PolyIdentities As New Dictionary(Of String, FnExprNode)(StringComparer.Ordinal)

        Public Sub New(parent As InferScope)
            Me.Parent = parent
        End Sub

        Public Function TryLookup(name As String, ByRef found As AxType) As Boolean
            Dim current As InferScope = Me
            While current IsNot Nothing
                If current.Vars.TryGetValue(name, found) Then Return True
                current = current.Parent
            End While
            found = Nothing
            Return False
        End Function
    End Class

    Friend Partial Class LlvmIRGenerator

        ' Prelude value names (spec 7.1) that local bindings and top-level names must not shadow.
        Private Shared Function IsPreludeValueName(name As String) As Boolean
            Select Case name
                Case "+", "-", "*", "/", "div", "mod", "pow", "abs", "neg", "min", "max", "gcd", "lcm",
                     "=", "!=", "<", "<=", ">", ">=", "cmp", "not", "xor", "even?", "odd?",
                     "toF64", "toRat", "toInt", "floor", "ceil", "trunc", "round",
                     "sqrt", "exp", "log", "sin", "cos", "tan", "pi", "inf", "nan", "nan?",
                     "total_cmp", "now_ms", "wrap+", "wrap-", "wrap*", "panic",
                     "toI8", "toI16", "toI32", "toI64", "toU8", "toU16", "toU32", "toU64",
                     "true", "false"
                    Return True
            End Select
            Return False
        End Function

        ' Reports T2002 when a new local binder shadows an enclosing local binding, a top-level
        ' definition, or a prelude value name (spec 5.4 rules 2-4).
        Private Sub CheckLocalShadowing(name As String, span As SourceSpan, outerScope As InferScope, context As String)
            If String.IsNullOrEmpty(name) OrElse name = "_" Then Return
            If IsPreludeValueName(name) Then
                Fail(span, DiagnosticCodes.ShadowedBinding,
                     context & " '" & name & "' shadows a prelude name",
                     "choose a different name; prelude names are always visible and cannot be shadowed")
                Return
            End If
            If _functions.ContainsKey(name) OrElse _globals.ContainsKey(name) Then
                Fail(span, DiagnosticCodes.ShadowedBinding,
                     context & " '" & name & "' shadows a top-level definition",
                     "choose a different name; top-level names cannot be shadowed")
                Return
            End If
            Dim current = outerScope
            While current IsNot Nothing
                If current.Vars.ContainsKey(name) OrElse current.PolyIdentities.ContainsKey(name) Then
                    Fail(span, DiagnosticCodes.ShadowedBinding,
                         context & " '" & name & "' shadows an enclosing local binding",
                         "choose a different name; AXIOM forbids shadowing (use (rebind name value) inside a single let to update a value)")
                    Return
                End If
                current = current.Parent
            End While
        End Sub

        Private ReadOnly _program As ProgramNode
        Private ReadOnly _unitList As IList(Of KeyValuePair(Of String, ProgramNode))
        Private ReadOnly _bag As DiagnosticBag
        Private ReadOnly _moduleName As String
        Private ReadOnly _sourceFileName As String
        Private ReadOnly _moduleKind As AxiomModuleKind
        Private ReadOnly _targetTriple As String
        Private ReadOnly _exportFilter As List(Of String)
        Private ReadOnly _externalFunctions As IReadOnlyList(Of AxiomExternalFunction)
        Private ReadOnly _externalRecords As IReadOnlyList(Of AxiomExternalRecord)
        Private ReadOnly _resources As IReadOnlyDictionary(Of String, AxiomProjectResource)

        Private _module As IRModule
        Private ReadOnly _forms As New List(Of AstNode)()
        Private ReadOnly _formFiles As New Dictionary(Of AstNode, String)()
        Private _currentFileName As String = String.Empty
        Private ReadOnly _functions As New Dictionary(Of String, FunctionSignature)(StringComparer.Ordinal)
        Private ReadOnly _globals As New Dictionary(Of String, GlobalBinding)(StringComparer.Ordinal)
        Private ReadOnly _exports As New List(Of FunctionSignature)()
        Private ReadOnly _functionObjects As New Dictionary(Of String, IRFunction)(StringComparer.Ordinal)
        Private _libraryInitObject As IRFunction
        Public Property ExportedFunctions As IReadOnlyList(Of AxiomApiFunction)
        Friend ReadOnly _exportRecords As New Dictionary(Of String, AxiomApiRecord)(StringComparer.Ordinal)
        Friend ReadOnly _exportStructTypes As New Dictionary(Of String, IRType)(StringComparer.Ordinal)
        Private ReadOnly _exprTypes As New Dictionary(Of ExprNode, AxType)()
        Private ReadOnly _inferLoopStack As New Stack(Of List(Of AxType))()
        Private ReadOnly _inferBlockStack As New Stack(Of InferBlockContext)()
        Private _inferFnDepth As Integer
        Private Const DeepDefinitionLineLimit As Integer = 80
        Private Const DeepDefinitionNestingLimit As Integer = 24
        Private Const DeepLetChainLimit As Integer = 4
        Private _letDepth As Integer
        Private ReadOnly _warnedDeepLetSpans As New HashSet(Of SourceSpan)()
        Private ReadOnly _warnedDeepDefns As New HashSet(Of DefnDeclaration)()
        Private ReadOnly _warnedTupleIndexSpans As New HashSet(Of SourceSpan)()
        Private ReadOnly _warnedPanicSpans As New HashSet(Of SourceSpan)()
        Private ReadOnly _externalRecordNames As New HashSet(Of String)(StringComparer.Ordinal)
        Private ReadOnly _warnedExternalMutationSpans As New HashSet(Of SourceSpan)()
        Private ReadOnly _recordDecls As New Dictionary(Of String, RecordDeclaration)(StringComparer.Ordinal)
        Private ReadOnly _resolvedRecords As New Dictionary(Of String, AxType)(StringComparer.Ordinal)
        Private ReadOnly _resolvedGenericRecords As New Dictionary(Of String, AxType)(StringComparer.Ordinal)
        Private ReadOnly _resolvingRecords As New HashSet(Of String)(StringComparer.Ordinal)
        Private ReadOnly _typeParamBindings As New Dictionary(Of String, AxType)(StringComparer.Ordinal)
        Private ReadOnly _fnParamHintStack As New Stack(Of Dictionary(Of String, AxType))()
        Friend ReadOnly _polyCallClones As New Dictionary(Of CallExprNode, FnExprNode)()
        Friend ReadOnly _polyValueClones As New Dictionary(Of NameExprNode, FnExprNode)()
        Private ReadOnly _dataDecls As New Dictionary(Of String, DataDeclaration)(StringComparer.Ordinal)
        Private ReadOnly _dataConstructors As New Dictionary(Of String, KeyValuePair(Of String, Integer))(StringComparer.Ordinal)
        Private ReadOnly _resolvedGenericData As New Dictionary(Of String, AxType)(StringComparer.Ordinal)

        Private _stringGlobals As Dictionary(Of String, String)
        Private _stringCounter As Integer
        Private _runtimeReady As Boolean
        Private _libraryInitedGlobal As String = "axm_library_inited"

        Private Const RtPrintStr As String = "axm_rt_print_str"
        Private Const RtPrintU64 As String = "axm_rt_print_u64"
        Private Const RtPrintI64 As String = "axm_rt_print_i64"
        Private Const RtPrintBool As String = "axm_rt_print_bool"
        Private Const RtReadInt As String = "axm_rt_read_int"
        Private Const LibraryInitFunction As String = "axm_library_init"

        Public Sub New(program As ProgramNode, bag As DiagnosticBag, Optional moduleName As String = "axiom_module", Optional sourceFileName As String = Nothing)
            Me.New(New List(Of KeyValuePair(Of String, ProgramNode)) From {
                New KeyValuePair(Of String, ProgramNode)(If(String.IsNullOrWhiteSpace(sourceFileName), moduleName, sourceFileName), program)
            }, bag, moduleName, AxiomModuleKind.Executable, Nothing)
        End Sub

        Public Sub New(units As IList(Of KeyValuePair(Of String, ProgramNode)), bag As DiagnosticBag, moduleName As String, moduleKind As AxiomModuleKind, Optional exportNames As IEnumerable(Of String) = Nothing, Optional externalFunctions As IEnumerable(Of AxiomExternalFunction) = Nothing, Optional resources As IEnumerable(Of AxiomProjectResource) = Nothing, Optional externalRecords As IEnumerable(Of AxiomExternalRecord) = Nothing, Optional targetTriple As String = Nothing)
            Me._unitList = units
            Me._program = If(units IsNot Nothing AndAlso units.Count > 0, units(0).Value, Nothing)
            Me._bag = bag
            Me._moduleName = If(String.IsNullOrWhiteSpace(moduleName), "axiom_module", moduleName)
            Me._sourceFileName = If(units IsNot Nothing AndAlso units.Count > 0, units(0).Key, Me._moduleName)
            Me._moduleKind = moduleKind
            Me._targetTriple = PlatformTarget.ResolveTargetTriple(targetTriple)
            Me._currentFileName = Me._sourceFileName
            If exportNames IsNot Nothing Then
                Me._exportFilter = exportNames.ToList()
            End If
            If externalFunctions IsNot Nothing Then
                Me._externalFunctions = externalFunctions.ToList()
            End If
            If resources IsNot Nothing Then
                Me._resources = resources.ToDictionary(Function(r) r.Name, Function(r) r, StringComparer.Ordinal)
            End If
            If externalRecords IsNot Nothing Then
                Me._externalRecords = externalRecords.ToList()
            End If
        End Sub

        Friend Function Generate() As IRModule
            FlattenUnits()
            CollectDefinitions()
            InferAll()
            EmitModule()
            Return _module
        End Function

        Private Sub FlattenUnits()
            If _unitList Is Nothing Then Return
            For Each unit In _unitList
                Dim fileName = If(String.IsNullOrWhiteSpace(unit.Key), _moduleName, unit.Key)
                _currentFileName = fileName
                FlattenForms(unit.Value.Forms, fileName)
            Next
        End Sub

        Private Sub FlattenForms(forms As IEnumerable(Of AstNode), fileName As String)
            For Each form In forms
                Dim modDecl = TryCast(form, ModuleDeclaration)
                If modDecl IsNot Nothing Then
                    FlattenForms(modDecl.Forms, fileName)
                Else
                    _forms.Add(form)
                    _formFiles(form) = fileName
                End If
            Next
        End Sub

        Private Function FormFile(form As AstNode) As String
            Dim fileName As String = Nothing
            If form IsNot Nothing AndAlso _formFiles.TryGetValue(form, fileName) Then Return fileName
            Return _currentFileName
        End Function

        Private Sub CollectDefinitions()
            RegisterRecordDeclarations()
            For Each form In _forms
                _currentFileName = FormFile(form)
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then
                    If _functions.ContainsKey(defn.Name) Then
                        Fail(defn.Span, DiagnosticCodes.NameCollision, "duplicate function definition '" & defn.Name & "'", "top-level names must be unique")
                    ElseIf IsPreludeValueName(defn.Name) Then
                        Fail(defn.Span, DiagnosticCodes.NameCollision, "top-level name '" & defn.Name & "' collides with a prelude name", "choose a different name; prelude names are always visible")
                    End If
                    Dim sig As New FunctionSignature With {
                        .Name = defn.Name,
                        .IRName = MangleGlobal(If(_moduleKind = AxiomModuleKind.Library OrElse _moduleKind = AxiomModuleKind.StaticLibrary, "axm_impl_", "axm_fn_"), defn.Name),
                        .ReturnType = ResolveType(defn.ReturnType, defn.ReturnType.Span, "return type of '" & defn.Name & "'"),
                        .Declaration = defn
                    }
                    For Each p In defn.Parameters
                        Dim pt = ResolveType(p.TypeAnnotation, p.Span, "parameter '" & p.Name & "' of '" & defn.Name & "'")
                        If pt.IsVoid Then
                            Fail(p.Span, DiagnosticCodes.IRUnsupported, "Unit is not a valid function parameter type", "use a value type such as Int, Bool, F64 or Str")
                        End If
                        sig.ParameterTypes.Add(pt)
                    Next
                    _functions(defn.Name) = sig
                End If
            Next

            If _externalFunctions IsNot Nothing Then
                For Each ext In _externalFunctions
                    _currentFileName = If(String.IsNullOrWhiteSpace(ext.SourceFile), _sourceFileName, ext.SourceFile)
                    If _functions.ContainsKey(ext.Name) Then
                        Fail(ext.Declaration.Span, DiagnosticCodes.IRUnsupported,
                             "name '" & ext.Name & "' is defined both locally and by a referenced AXIOM library",
                             "rename the local defn or avoid referencing the conflicting library")
                    End If
                    Dim extSig As New FunctionSignature With {
                        .Name = ext.Name,
                        .IRName = MangleGlobal("axm_impl_", ext.Name),
                        .ReturnType = ResolveType(ext.Declaration.ReturnType, ext.Declaration.ReturnType.Span, "return type of referenced function '" & ext.Name & "'"),
                        .Declaration = ext.Declaration,
                        .IsExternal = True
                    }
                    For Each p In ext.Declaration.Parameters
                        Dim pt = ResolveType(p.TypeAnnotation, p.Span, "parameter '" & p.Name & "' of referenced function '" & ext.Name & "'")
                        If pt.IsVoid Then
                            Fail(p.Span, DiagnosticCodes.IRUnsupported, "Unit is not a valid function parameter type", Nothing)
                        End If
                        extSig.ParameterTypes.Add(pt)
                    Next
                    _functions(ext.Name) = extSig
                Next
                _currentFileName = _sourceFileName
            End If

            For Each form In _forms
                _currentFileName = FormFile(form)
                Dim defDecl = TryCast(form, DefDeclaration)
                If defDecl IsNot Nothing Then
                    If _globals.ContainsKey(defDecl.Name) OrElse _functions.ContainsKey(defDecl.Name) Then
                        Fail(defDecl.Span, DiagnosticCodes.NameCollision, "duplicate top-level name '" & defDecl.Name & "'", "top-level names must be unique")
                    ElseIf IsPreludeValueName(defDecl.Name) Then
                        Fail(defDecl.Span, DiagnosticCodes.NameCollision, "top-level name '" & defDecl.Name & "' collides with a prelude name", "choose a different name; prelude names are always visible")
                    End If
                    Dim t = ResolveType(defDecl.TypeAnnotation, defDecl.TypeAnnotation.Span, "type of '" & defDecl.Name & "'")
                    If t.IsVoid Then Fail(defDecl.Span, DiagnosticCodes.IRUnsupported, "def value must have a value type", "Unit is not a valid global value type")
                    _globals(defDecl.Name) = New GlobalBinding With {
                        .Name = defDecl.Name,
                        .IRName = MangleGlobal("axm_g_", defDecl.Name),
                        .ValueType = t,
                        .Declaration = defDecl
                    }
                End If
            Next


            ' Force resolution of all non-generic records so definition/cycle errors are reported eagerly.
            For Each recordName In _recordDecls.Keys.ToList()
                Dim recDeclCheck = _recordDecls(recordName)
                If recDeclCheck.TypeParameters IsNot Nothing AndAlso recDeclCheck.TypeParameters.Count > 0 Then Continue For
                Dim recType = ResolveRecordType(recordName, recDeclCheck.Span, "record definition")
                Dim fields = _recordDecls(recordName).Fields
                For i As Integer = 0 To fields.Count - 1
                    If recType.TupleElements(i).IsVoid Then
                        Fail(fields(i).Span, DiagnosticCodes.IRUnsupported, "record field '" & fields(i).Name & "' of '" & recordName & "' must have a value type", Nothing)
                    End If
                    If recType.TupleElements(i).IsVector Then
                        Fail(fields(i).Span, DiagnosticCodes.IRUnsupported, "SIMD vectors cannot be stored inside record fields", Nothing)
                    End If
                Next
            Next

            If _moduleKind = AxiomModuleKind.Library OrElse _moduleKind = AxiomModuleKind.StaticLibrary Then
                _exports.Clear()
                If _exportFilter Is Nothing OrElse _exportFilter.Count = 0 Then
                    For Each form In _forms
                        _currentFileName = FormFile(form)
                        Dim d = TryCast(form, DefnDeclaration)
                        If d IsNot Nothing Then _exports.Add(_functions(d.Name))
                    Next
                Else
                    Dim seen As New HashSet(Of String)(StringComparer.Ordinal)
                    For Each exportName In _exportFilter
                        If Not seen.Add(exportName) Then Continue For
                        Dim sig As FunctionSignature = Nothing
                        If Not _functions.TryGetValue(exportName, sig) Then
                            Dim span As SourceSpan = DummySpan()
                            If _forms.Count > 0 Then
                                span = _forms(0).Span
                                _currentFileName = FormFile(_forms(0))
                            End If
                            Fail(span, DiagnosticCodes.IRUndefinedName,
                                 "exported API function '" & exportName & "' is not defined by a top-level defn",
                                 "list top-level AXIOM defn names in the axproj 'exports' array, or omit exports to export all functions")
                        End If
                        _exports.Add(sig)
                    Next
                End If
                For Each sig In _exports
                    sig.IsExported = True
                Next
                If _moduleKind = AxiomModuleKind.Library OrElse _moduleKind = AxiomModuleKind.StaticLibrary Then
                    BuildExportedFunctions()
                End If
            End If
        End Sub

        Private Function DummySpan() As SourceSpan
            Dim pos As New SourcePosition(1, 1, 0)
            Return New SourceSpan(pos, pos)
        End Function

        Private Sub BuildExportedFunctions()
            _exportRecords.Clear()
            Dim list As New List(Of AxiomApiFunction)()
            For Each sig In _exports
                If sig.ReturnType.IsArray Then
                    Fail(sig.Declaration.Span, DiagnosticCodes.IRUnsupported,
                         "exported API function '" & sig.Name & "' cannot return an Arr/Vec value directly",
                         "write into a caller-provided (Arr F64) output parameter instead and return Unit or Int")
                End If
                If sig.ReturnType.IsVector Then
                    Fail(sig.Declaration.Span, DiagnosticCodes.IRUnsupported,
                         "exported API function '" & sig.Name & "' cannot return a SIMD vector directly",
                         "write results into a caller-provided (Arr F64) output parameter with v4_store, or reduce the vector with hsum/hmax/hmin")
                End If
                Dim pars As New List(Of AxiomApiParameter)()
                For i As Integer = 0 To sig.ParameterTypes.Count - 1
                    If sig.ParameterTypes(i).IsVector Then
                        Fail(sig.Declaration.Span, DiagnosticCodes.IRUnsupported,
                             "exported API function '" & sig.Name & "' cannot expose SIMD vector parameter '" & If(i < sig.Declaration.Parameters.Count, sig.Declaration.Parameters(i).Name, "arg" & i.ToString()) & "' across the C ABI",
                             "pass (Arr F64)/(Arr F32) buffers across the ABI and construct vectors inside the function with v4_load/v4_splat")
                    End If
                    Dim pName = If(i < sig.Declaration.Parameters.Count, sig.Declaration.Parameters(i).Name, "arg" & i.ToString())
                    Dim pt = sig.ParameterTypes(i)
                    pars.Add(New AxiomApiParameter(pName, ToApiType(pt), ToCApiType(pt), GetApiRecord(pt)))
                Next
                Dim returnRecord = GetApiRecord(sig.ReturnType)
                list.Add(New AxiomApiFunction(sig.Name, MangleGlobal("axm_fn_", sig.Name), ToApiType(sig.ReturnType), pars, ToCApiType(sig.ReturnType), returnRecord))
            Next
            Me.ExportedFunctions = list.AsReadOnly()
        End Sub

        Friend Shared Function IsScalarRecordFieldType(t As AxType) As Boolean
            If t Is Nothing OrElse t.IsVoid OrElse t.IsBottom Then Return False
            Return t.IsInteger OrElse t.IsFloat OrElse t.IsBool OrElse t.IsChar OrElse t.IsOrdering
        End Function

        Friend Shared Function IsCReprRecord(t As AxType) As Boolean
            If t Is Nothing OrElse Not t.IsRecord OrElse t.TupleElements Is Nothing Then Return False
            If t.TupleElements.Count = 0 Then Return False
            For Each ft In t.TupleElements
                If Not IsScalarRecordFieldType(ft) Then Return False
            Next
            Return True
        End Function

        Friend Shared Function RecordCName(name As String) As String
            Dim sb As New System.Text.StringBuilder("AxmRec_")
            For Each ch In If(name, "Record")
                Dim code = AscW(ch)
                Dim ok = (code >= 48 AndAlso code <= 57) OrElse (code >= 65 AndAlso code <= 90) OrElse (code >= 97 AndAlso code <= 122) OrElse code = 95
                If ok Then sb.Append(ch) Else sb.Append("_"c)
            Next
            Return sb.ToString()
        End Function

        Private Function GetApiRecord(t As AxType) As AxiomApiRecord
            If t Is Nothing OrElse Not t.IsRecord Then Return Nothing
            Dim existing As AxiomApiRecord = Nothing
            If _exportRecords.TryGetValue(t.RecordName, existing) Then Return existing
            Dim cRepr = IsCReprRecord(t)
            Dim fields As New List(Of AxiomApiRecordField)()
            If cRepr Then
                For i As Integer = 0 To t.TupleElements.Count - 1
                    Dim ft = t.TupleElements(i)
                    fields.Add(New AxiomApiRecordField(If(t.RecordFieldNames IsNot Nothing AndAlso i < t.RecordFieldNames.Count, t.RecordFieldNames(i), "f" & i.ToString()), ToCApiType(ft), ToApiType(ft)))
                Next
            End If
            Dim rec As New AxiomApiRecord(t.RecordName, RecordCName(t.RecordName), cRepr, fields)
            _exportRecords(t.RecordName) = rec
            Return rec
        End Function

        Private Function ToApiType(t As AxType) As AxiomApiType
            If t.IsUnit Then Return AxiomApiType.Void
            If t.IsRecord Then
                If IsCReprRecord(t) Then Return AxiomApiType.Record
                Return AxiomApiType.OpaquePointer
            End If
            Select Case t.Kind
                Case AxKind.Bool
                    Return AxiomApiType.Boolean
                Case AxKind.Str
                    Return AxiomApiType.Utf8String
                Case AxKind.VectorValue
                    Fail(If(_forms.Count > 0, _forms(0).Span, DummySpan()), DiagnosticCodes.IRUnsupported,
                         "SIMD vectors cannot cross the exported C ABI directly", "use (Arr F64) buffers and v4_load/v4_store inside exported functions")
                Case AxKind.ArrayValue
                    If t.ElementType IsNot Nothing AndAlso t.ElementType.IsFloat AndAlso t.ElementType.IRType.Kind = IRTypeKind.Float64 Then
                        Return AxiomApiType.F64Array
                    End If
                    Fail(If(_forms.Count > 0, _forms(0).Span, DummySpan()), DiagnosticCodes.IRUnsupported,
                         "interop arrays currently support only (Arr F64)", "use (Arr F64) for native array parameters")
                Case AxKind.IntValue
                    Select Case t.IRType.BitWidth
                        Case 64 : Return AxiomApiType.Int64
                        Case 32 : Return AxiomApiType.Int32
                        Case 16 : Return AxiomApiType.Int16
                        Case 8 : Return AxiomApiType.Int8
                    End Select
                Case AxKind.Float
                    If t.IRType.Kind = IRTypeKind.Float32 Then Return AxiomApiType.Float32
                    Return AxiomApiType.Float64
            End Select
            Return AxiomApiType.OpaquePointer
        End Function

        ''' <summary>Maps an AXIOM type to the exact C/C++ ABI type used by exported function signatures.</summary>
        Private Function ToCApiType(t As AxType) As String
            If t Is Nothing OrElse t.IsUnit OrElse t.IsBottom Then Return "void"
            If t.IsRecord Then
                If IsCReprRecord(t) Then Return RecordCName(t.RecordName)
                Return "void*"
            End If
            Select Case t.Kind
                Case AxKind.Bool
                    Return "bool"
                Case AxKind.IntValue
                    Select Case t.IRType.BitWidth
                        Case 64 : Return "int64_t"
                        Case 32 : Return "int32_t"
                        Case 16 : Return "int16_t"
                        Case 8 : Return "int8_t"
                    End Select
                    Return "int64_t"
                Case AxKind.Float
                    If t.IRType.Kind = IRTypeKind.Float32 Then Return "float"
                    Return "double"
                Case AxKind.Str
                    Return "const char*"
                Case AxKind.CharValue, AxKind.Ordering
                    Return "int32_t"
                Case AxKind.ArrayValue
                    If t.ElementType IsNot Nothing AndAlso t.ElementType.IsFloat AndAlso t.ElementType.IRType.Kind = IRTypeKind.Float64 Then
                        Return "double*"
                    End If
                    Return "void*"
                Case AxKind.VectorValue
                    Return "void*"
                Case Else
                    Return "void*"
            End Select
        End Function

        Private Function MangleGlobal(prefix As String, name As String) As String
            Dim sb As New System.Text.StringBuilder(prefix)
            For Each ch In name
                Dim code = AscW(ch)
                Dim isLetter = (code >= 48 AndAlso code <= 57) OrElse (code >= 65 AndAlso code <= 90) OrElse (code >= 97 AndAlso code <= 122) OrElse code = 95
                If isLetter Then
                    sb.Append(ch)
                Else
                    sb.Append("_x").Append(code.ToString("X4"))
                End If
            Next
            Return sb.ToString()
        End Function

        Private Function ResolveType(node As TypeNode, span As SourceSpan, context As String) As AxType
            Dim unitType = TryCast(node, UnitTypeNode)
            If unitType IsNot Nothing Then Return AxType.UnitType

            Dim named = TryCast(node, NamedTypeNode)
            If named IsNot Nothing Then
                Dim boundParam As AxType = Nothing
                If _typeParamBindings.TryGetValue(named.Name, boundParam) Then Return boundParam
                If named.IsTypeVariable Then
                    Fail(span, DiagnosticCodes.IRUnsupported, "generic type variable '" & named.Name & "' is not supported by the LLVM backend", "use a concrete type such as Int, Bool, F64 or Str")
                End If
                Select Case named.Name
                    Case "Unit"
                        Return AxType.UnitType
                    Case "Bool"
                        Return AxType.BoolType
                    Case "Str"
                        Return AxType.StrType
                    Case "Char"
                        Return AxType.CharType
                    Case "Ordering"
                        Return AxType.OrderingType
                    Case "Bytes"
                        Return AxType.BytesType
                    Case "Dsu"
                        Return AxType.HandleOf("Dsu")
                    Case "Graph"
                        Return AxType.HandleOf("Graph")
                    Case "Rng"
                        Return AxType.HandleOf("Rng")
                    Case "F64"
                        Return AxType.FloatType(IRType.Double)
                    Case "F32"
                        Return AxType.FloatType(IRType.Float)
                    Case "Int"
                        Return AxType.IntegerType(IRType.I64, "Int")
                    Case "Rat"
                        Return AxType.RatType
                    Case "I8"
                        Return AxType.IntegerType(IRType.I8, "I8")
                    Case "U8"
                        Return AxType.IntegerType(IRType.I8, "U8")
                    Case "I16"
                        Return AxType.IntegerType(IRType.I16, "I16")
                    Case "U16"
                        Return AxType.IntegerType(IRType.I16, "U16")
                    Case "I32"
                        Return AxType.IntegerType(IRType.I32, "I32")
                    Case "U32"
                        Return AxType.IntegerType(IRType.I32, "U32")
                    Case "I64"
                        Return AxType.IntegerType(IRType.I64, "I64")
                    Case "U64"
                        Return AxType.IntegerType(IRType.I64, "U64")
                    Case Else
                        If _dataDecls.ContainsKey(named.Name) Then
                            Dim ddecl As DataDeclaration = _dataDecls(named.Name)
                            If ddecl.TypeParameters IsNot Nothing AndAlso ddecl.TypeParameters.Count > 0 Then
                                Fail(span, DiagnosticCodes.IRUnsupported, "generic data type '" & named.Name & "' requires " & ddecl.TypeParameters.Count.ToString() & " type argument(s)", "write (" & named.Name & " " & String.Join(" ", ddecl.TypeParameters) & ") with concrete types")
                            End If
                            Return InstantiateDataType(named.Name, New List(Of AxType)(), span, context)
                        End If
                        If _recordDecls.ContainsKey(named.Name) Then
                            Dim recDecl As RecordDeclaration = _recordDecls(named.Name)
                            If recDecl.TypeParameters IsNot Nothing AndAlso recDecl.TypeParameters.Count > 0 Then
                                Fail(span, DiagnosticCodes.IRUnsupported, "generic record '" & named.Name & "' requires " & recDecl.TypeParameters.Count.ToString() & " type argument(s)", "write (" & named.Name & " " & String.Join(" ", recDecl.TypeParameters) & ") with concrete types, e.g. (" & named.Name & " " & String.Join(" ", Enumerable.Repeat("Int", recDecl.TypeParameters.Count)) & ")")
                            End If
                            Return ResolveRecordType(named.Name, span, context)
                        End If
                        Fail(span, DiagnosticCodes.IRUnsupported, "type '" & named.Name & "' is not supported by the LLVM backend for " & context,
                             "supported types: Int, I8/I16/I32/I64, U8/U16/U32/U64, F32, F64, Bool, Char, Str, Bytes, Ordering, Unit, (Opt T), (Res T E), (Vec T), (List T), (Set T), (Map K V), (Ref T), (Tuple ...), (-> ...), declared record types")
                End Select
            End If

            Dim tupleNode = TryCast(node, TupleTypeNode)
            If tupleNode IsNot Nothing Then
                If tupleNode.Elements.Count < 2 Then
                    Fail(span, DiagnosticCodes.IRUnsupported, "Tuple requires at least two element types", "example: (Tuple Int Int)")
                End If
                Dim elems As New List(Of AxType)()
                For Each e In tupleNode.Elements
                    elems.Add(ResolveType(e, e.Span, "element type of Tuple for " & context))
                Next
                Return AxType.TupleOf(elems)
            End If

            Dim fnType = TryCast(node, FunctionTypeNode)
            If fnType IsNot Nothing Then
                Dim ptypes As New List(Of AxType)()
                For Each p In fnType.ParameterTypes
                    ptypes.Add(ResolveType(p, p.Span, "parameter type of function type for " & context))
                Next
                Dim ret = ResolveType(fnType.ReturnType, fnType.ReturnType.Span, "return type of function type for " & context)
                Return AxType.FunctionOf(ptypes, ret)
            End If

            Dim app = TryCast(node, TypeApplicationNode)
            If app IsNot Nothing Then
                Select Case app.Name
                    Case "Arr"
                        If app.Arguments.Count <> 1 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, app.Name & " requires exactly one element type argument", "example: (Arr F64)")
                        End If
                        Dim elem = ResolveType(app.Arguments(0), app.Arguments(0).Span, "element type of " & app.Name & " for " & context)
                        If elem.IsArray OrElse elem.IsVector OrElse elem.IsVoid Then
                            Fail(span, DiagnosticCodes.IRUnsupported, app.Name & " element type must be a scalar value type", "supported element types: Int/fixed integers, F32, F64, Bool, Str")
                        End If
                        Return AxType.ArrayOf(elem)
                    Case "Vec"
                        If app.Arguments.Count <> 1 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Vec requires exactly one element type argument", "example: (Vec Int)")
                        End If
                        Dim elem = ResolveType(app.Arguments(0), app.Arguments(0).Span, "element type of Vec for " & context)
                        If elem.IsVoid OrElse elem.IsBottom OrElse elem.IsVector Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Vec element type must be a value type", Nothing)
                        End If
                        Return AxType.VecOf(elem)
                    Case "Opt"
                        If app.Arguments.Count <> 1 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Opt requires exactly one element type argument", "example: (Opt Int)")
                        End If
                        Dim elem = ResolveType(app.Arguments(0), app.Arguments(0).Span, "element type of Opt for " & context)
                        If elem.IsVoid OrElse elem.IsBottom Then Fail(span, DiagnosticCodes.IRUnsupported, "Opt element type must be a value type", Nothing)
                        Return AxType.OptOf(elem)
                    Case "Res"
                        If app.Arguments.Count <> 2 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Res requires exactly two type arguments", "example: (Res Int Str)")
                        End If
                        Dim okT = ResolveType(app.Arguments(0), app.Arguments(0).Span, "Ok type of Res for " & context)
                        Dim errT = ResolveType(app.Arguments(1), app.Arguments(1).Span, "Err type of Res for " & context)
                        Return AxType.ResOf(okT, errT)
                    Case "List"
                        If app.Arguments.Count <> 1 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "List requires exactly one element type argument", "example: (List Int)")
                        End If
                        Return AxType.ListOf(ResolveType(app.Arguments(0), app.Arguments(0).Span, "element type of List for " & context))
                    Case "Set"
                        If app.Arguments.Count <> 1 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Set requires exactly one element type argument", "example: (Set Int)")
                        End If
                        Return AxType.SetOf(ResolveType(app.Arguments(0), app.Arguments(0).Span, "element type of Set for " & context))
                    Case "Map"
                        If app.Arguments.Count <> 2 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Map requires exactly two type arguments", "example: (Map Int Str)")
                        End If
                        Dim kt = ResolveType(app.Arguments(0), app.Arguments(0).Span, "key type of Map for " & context)
                        Dim vt = ResolveType(app.Arguments(1), app.Arguments(1).Span, "value type of Map for " & context)
                        Return AxType.MapOf(kt, vt)
                    Case "Ref"
                        If app.Arguments.Count <> 1 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Ref requires exactly one element type argument", "example: (Ref Int)")
                        End If
                        Return AxType.RefOf(ResolveType(app.Arguments(0), app.Arguments(0).Span, "element type of Ref for " & context))
                    Case "Tuple"
                        If app.Arguments.Count < 2 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, "Tuple requires at least two element types", "example: (Tuple Int Int)")
                        End If
                        Dim elems As New List(Of AxType)()
                        For Each a In app.Arguments
                            elems.Add(ResolveType(a, a.Span, "element type of Tuple for " & context))
                        Next
                        Return AxType.TupleOf(elems)
                    Case "Heap", "Deque", "SegTree", "Fenwick"
                        If app.Arguments.Count <> 1 Then
                            Fail(span, DiagnosticCodes.IRUnsupported, app.Name & " requires exactly one element type argument", "example: (" & app.Name & " Int)")
                        End If
                        Dim elem = ResolveType(app.Arguments(0), app.Arguments(0).Span, "element type of " & app.Name & " for " & context)
                        Return AxType.HandleOf(app.Name, elem)
                    Case Else
                        If _dataDecls.ContainsKey(app.Name) Then
                            Dim ddecl As DataDeclaration = _dataDecls(app.Name)
                            If ddecl.TypeParameters Is Nothing OrElse ddecl.TypeParameters.Count <> app.Arguments.Count Then
                                Fail(span, DiagnosticCodes.IRTypeMismatch, "data type '" & app.Name & "' expects " & If(ddecl.TypeParameters Is Nothing, 0, ddecl.TypeParameters.Count).ToString() & " type argument(s), found " & app.Arguments.Count.ToString(), Nothing)
                            End If
                            Dim dargs As New List(Of AxType)()
                            For Each da In app.Arguments
                                Dim dt = ResolveType(da, da.Span, "type argument of data '" & app.Name & "' for " & context)
                                If dt.IsVoid OrElse dt.IsVector OrElse dt.IsBottom Then Fail(da.Span, DiagnosticCodes.IRTypeMismatch, "data type argument must be a value type", Nothing)
                                dargs.Add(dt)
                            Next
                            Return InstantiateDataType(app.Name, dargs, span, context)
                        End If
                        If _recordDecls.ContainsKey(app.Name) Then
                            Dim gdecl As RecordDeclaration = _recordDecls(app.Name)
                            If gdecl.TypeParameters Is Nothing OrElse gdecl.TypeParameters.Count = 0 Then
                                Fail(span, DiagnosticCodes.IRTypeMismatch, "record '" & app.Name & "' is not generic and takes no type arguments", "write " & app.Name & " without parentheses")
                            End If
                            If app.Arguments.Count <> gdecl.TypeParameters.Count Then
                                Fail(span, DiagnosticCodes.IRTypeMismatch, "record '" & app.Name & "' expects " & gdecl.TypeParameters.Count.ToString() & " type argument(s), found " & app.Arguments.Count.ToString(), Nothing)
                            End If
                            Dim gargs As New List(Of AxType)()
                            For Each ga In app.Arguments
                                Dim gt = ResolveType(ga, ga.Span, "type argument of record '" & app.Name & "' for " & context)
                                If gt.IsVoid OrElse gt.IsVector OrElse gt.IsBottom Then Fail(ga.Span, DiagnosticCodes.IRTypeMismatch, "record '" & app.Name & "' type argument must be a value type", Nothing)
                                gargs.Add(gt)
                            Next
                            Return InstantiateGenericRecord(app.Name, gargs, span, context)
                        End If
                End Select
            End If

            If app IsNot Nothing Then
                Dim laneCount As Integer = 0
                Dim simdSuffix As String = Nothing
                If TryParseSimdVectorHead(app.Name, laneCount, simdSuffix) AndAlso simdSuffix Is Nothing Then
                    If app.Arguments.Count <> 1 Then
                        Fail(span, DiagnosticCodes.IRUnsupported, app.Name & " requires exactly one lane type argument", "examples: (V4 F64), (V8 F32), (V4 I32), (V4 Bool)")
                    End If
                    Dim lane = ResolveType(app.Arguments(0), app.Arguments(0).Span, "lane type of " & app.Name & " for " & context)
                    If Not (lane.IsNumeric OrElse lane.IsBool) Then
                        Fail(span, DiagnosticCodes.IRUnsupported, app.Name & " lane type must be Bool or a scalar numeric type, found " & lane.Describe(),
                             "supported SIMD lane types: F64, F32, I64/U64, I32/U32, I16/U16, I8/U8, Bool (mask)")
                    End If
                    Return AxType.VectorOf(lane, laneCount)
                End If
            End If

            Fail(span, DiagnosticCodes.IRUnsupported, "this type form is not supported by the LLVM backend for " & context,
                 "supported types: Int, I8/I16/I32/I64, U8/U16/U32/U64, F32, F64, Bool, Char, Str, Bytes, Ordering, Unit, (Arr T), (Vec T), (Opt T), (Res T E), (List T), (Set T), (Map K V), (Ref T), (Tuple ...), (-> ...), (V2/V4/V8/V16 T), Dsu, Heap, Deque, SegTree, Fenwick, Graph, Rng")
            Return AxType.BottomType
        End Function

        Private Sub RegisterRecordDeclarations()
            _recordDecls.Clear()
            _externalRecordNames.Clear()
            _resolvedRecords.Clear()
            _resolvedGenericRecords.Clear()
            _typeParamBindings.Clear()
            _resolvingRecords.Clear()
            For Each form In _forms
                Dim recDecl = TryCast(form, RecordDeclaration)
                If recDecl Is Nothing Then Continue For
                _currentFileName = FormFile(form)
                If _recordDecls.ContainsKey(recDecl.Name) Then
                    Fail(recDecl.Span, DiagnosticCodes.NameCollision, "duplicate record definition '" & recDecl.Name & "'", "record type names must be unique")
                End If
                If _functions.ContainsKey(recDecl.Name) Then
                    Fail(recDecl.Span, DiagnosticCodes.NameCollision, "record name '" & recDecl.Name & "' conflicts with a function name", "type and value names share the top-level namespace")
                End If
                _recordDecls(recDecl.Name) = recDecl
            Next
            _dataDecls.Clear()
            _dataConstructors.Clear()
            _resolvedGenericData.Clear()
            For Each form In _forms
                Dim dataDecl = TryCast(form, DataDeclaration)
                If dataDecl Is Nothing Then Continue For
                _currentFileName = FormFile(form)
                If _dataDecls.ContainsKey(dataDecl.Name) OrElse _recordDecls.ContainsKey(dataDecl.Name) OrElse _functions.ContainsKey(dataDecl.Name) Then
                    Fail(dataDecl.Span, DiagnosticCodes.NameCollision, "duplicate type name '" & dataDecl.Name & "'", "type names must be unique")
                End If
                _dataDecls(dataDecl.Name) = dataDecl
                For ci As Integer = 0 To dataDecl.Constructors.Count - 1
                    Dim con = dataDecl.Constructors(ci)
                    If _dataConstructors.ContainsKey(con.Name) Then
                        Fail(con.Span, DiagnosticCodes.NameCollision, "duplicate constructor name '" & con.Name & "'", "constructor names must be unique")
                    End If
                    _dataConstructors(con.Name) = New KeyValuePair(Of String, Integer)(dataDecl.Name, ci)
                Next
            Next
            Dim localNames As New HashSet(Of String)(_recordDecls.Keys, StringComparer.Ordinal)
            If _externalRecords IsNot Nothing Then
                For Each ext In _externalRecords
                    If localNames.Contains(ext.Name) Then Continue For
                    If _recordDecls.ContainsKey(ext.Name) Then
                        Fail(ext.Declaration.Span, DiagnosticCodes.NameCollision, "duplicate referenced record '" & ext.Name & "'", "referenced AXIOM libraries must export distinct record type names")
                    End If
                    _recordDecls(ext.Name) = ext.Declaration
                    _formFiles(ext.Declaration) = ext.SourceFile
                    _externalRecordNames.Add(ext.Name)
                Next
            End If
        End Sub

        Friend Function ResolveRecordType(name As String, span As SourceSpan, context As String) As AxType
            Dim existing As AxType = Nothing
            If _resolvedRecords.TryGetValue(name, existing) Then Return existing
            Dim decl As RecordDeclaration = Nothing
            If Not _recordDecls.TryGetValue(name, decl) Then
                Fail(span, DiagnosticCodes.IRUnsupported, "type '" & name & "' is not defined (" & context & ")", "declare it with (record " & name & " () (field Type) ...) or use a supported built-in type")
            End If
            If decl.TypeParameters IsNot Nothing AndAlso decl.TypeParameters.Count > 0 Then
                Fail(decl.Span, DiagnosticCodes.IRUnsupported, "generic record '" & name & "' is not supported by the LLVM backend yet", "use a concrete record without type parameters")
            End If
            If Not _resolvingRecords.Add(name) Then
                Fail(span, DiagnosticCodes.IRUnsupported, "record field types must not form a cycle (involving '" & name & "')", "break the recursive field dependency with a Vec/Map index or an indirect handle")
            End If
            Try
                Dim fieldNames As New List(Of String)()
                Dim fieldTypes As New List(Of AxType)()
                For Each f In decl.Fields
                    If String.IsNullOrEmpty(f.Name) Then
                        Fail(f.Span, DiagnosticCodes.IRUnsupported, "record fields must have names", "write (fieldName Type)")
                    End If
                    Dim ft = ResolveType(f.TypeAnnotation, f.TypeAnnotation.Span, "field '" & f.Name & "' of record '" & name & "'")
                    fieldNames.Add(f.Name)
                    fieldTypes.Add(ft)
                Next
                Dim recType = AxType.RecordOf(name, fieldNames, fieldTypes)
                _resolvedRecords(name) = recType
                Return recType
            Finally
                _resolvingRecords.Remove(name)
            End Try
        End Function

        Friend Function InstantiateGenericRecord(name As String, argTypes As List(Of AxType), span As SourceSpan, context As String) As AxType
            Dim decl As RecordDeclaration = Nothing
            If Not _recordDecls.TryGetValue(name, decl) Then
                Fail(span, DiagnosticCodes.IRUnsupported, "record type '" & name & "' is not defined", Nothing)
            End If
            If decl.TypeParameters Is Nothing OrElse decl.TypeParameters.Count <> argTypes.Count Then
                Fail(span, DiagnosticCodes.IRTypeMismatch, "record '" & name & "' expects " & If(decl.TypeParameters Is Nothing, 0, decl.TypeParameters.Count).ToString() & " type argument(s)", Nothing)
            End If
            Dim key = name & "<" & String.Join(",", argTypes.Select(Function(t) t.Describe())) & ">"
            Dim existing As AxType = Nothing
            If _resolvedGenericRecords.TryGetValue(key, existing) Then Return existing
            If Not _resolvingRecords.Add(name) Then
                Fail(span, DiagnosticCodes.IRUnsupported, "record field types must not form a cycle (involving '" & name & "')", "break the recursive field dependency with a Vec/Map index or an indirect handle")
            End If
            Dim saved As New Dictionary(Of String, AxType)(_typeParamBindings, StringComparer.Ordinal)
            Try
                For i As Integer = 0 To decl.TypeParameters.Count - 1
                    _typeParamBindings(decl.TypeParameters(i)) = argTypes(i)
                Next
                Dim fieldNames As New List(Of String)()
                Dim fieldTypes As New List(Of AxType)()
                For Each f In decl.Fields
                    If String.IsNullOrEmpty(f.Name) Then
                        Fail(f.Span, DiagnosticCodes.IRUnsupported, "record fields must have names", "write (fieldName Type)")
                    End If
                    Dim ft = ResolveType(f.TypeAnnotation, f.TypeAnnotation.Span, "field '" & f.Name & "' of record '" & name & "'")
                    If ft.IsVoid Then Fail(f.Span, DiagnosticCodes.IRUnsupported, "record field '" & f.Name & "' of '" & name & "' must have a value type", Nothing)
                    If ft.IsVector Then Fail(f.Span, DiagnosticCodes.IRUnsupported, "SIMD vectors cannot be stored inside record fields", Nothing)
                    fieldNames.Add(f.Name)
                    fieldTypes.Add(ft)
                Next
                Dim recType = AxType.RecordOf(name, fieldNames, fieldTypes)
                _resolvedGenericRecords(key) = recType
                Return recType
            Finally
                _typeParamBindings.Clear()
                For Each kv In saved
                    _typeParamBindings(kv.Key) = kv.Value
                Next
                _resolvingRecords.Remove(name)
            End Try
        End Function

        Private Function TryMatchTypeTemplate(node As TypeNode, actual As AxType, paramNames As List(Of String), bindings As Dictionary(Of String, AxType)) As Boolean
            If node Is Nothing OrElse actual Is Nothing Then Return True
            Dim named = TryCast(node, NamedTypeNode)
            If named IsNot Nothing Then
                If paramNames.Contains(named.Name) Then
                    Dim bound As AxType = Nothing
                    If bindings.TryGetValue(named.Name, bound) Then Return bound.SameAs(actual)
                    bindings(named.Name) = actual
                    Return True
                End If
                Return True
            End If
            Dim app = TryCast(node, TypeApplicationNode)
            If app IsNot Nothing Then
                Select Case app.Name
                    Case "Vec"
                        Return actual.IsVec AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings)
                    Case "Arr"
                        Return actual.IsArray AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings)
                    Case "Opt"
                        Return actual.IsOpt AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings)
                    Case "List"
                        Return actual.IsList AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings)
                    Case "Set"
                        Return actual.IsSet AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings)
                    Case "Ref"
                        Return actual.IsRef AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings)
                    Case "Map"
                        Return actual.IsMap AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings) AndAlso TryMatchTypeTemplate(app.Arguments(1), actual.ValueType, paramNames, bindings)
                    Case "Res"
                        Return actual.IsRes AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings) AndAlso TryMatchTypeTemplate(app.Arguments(1), actual.ValueType, paramNames, bindings)
                    Case "Heap", "Deque", "SegTree", "Fenwick"
                        Return actual.IsHandle AndAlso String.Equals(actual.HandleName, app.Name, StringComparison.Ordinal) AndAlso TryMatchTypeTemplate(app.Arguments(0), actual.ElementType, paramNames, bindings)
                    Case Else
                        Return True
                End Select
            End If
            Dim tup = TryCast(node, TupleTypeNode)
            If tup IsNot Nothing Then
                If Not actual.IsTuple OrElse actual.TupleElements.Count <> tup.Elements.Count Then Return False
                For i As Integer = 0 To tup.Elements.Count - 1
                    If Not TryMatchTypeTemplate(tup.Elements(i), actual.TupleElements(i), paramNames, bindings) Then Return False
                Next
                Return True
            End If
            Dim fnNode = TryCast(node, FunctionTypeNode)
            If fnNode IsNot Nothing Then
                If Not actual.IsFunction OrElse actual.FunctionParameters.Count <> fnNode.ParameterTypes.Count Then Return False
                For i As Integer = 0 To fnNode.ParameterTypes.Count - 1
                    If Not TryMatchTypeTemplate(fnNode.ParameterTypes(i), actual.FunctionParameters(i), paramNames, bindings) Then Return False
                Next
                Return TryMatchTypeTemplate(fnNode.ReturnType, actual.FunctionReturn, paramNames, bindings)
            End If
            Return True
        End Function

        Friend Function InstantiateDataType(name As String, argTypes As List(Of AxType), span As SourceSpan, context As String) As AxType
            Dim decl As DataDeclaration = Nothing
            If Not _dataDecls.TryGetValue(name, decl) Then
                Fail(span, DiagnosticCodes.IRUnsupported, "data type '" & name & "' is not defined", Nothing)
            End If
            Dim nparams = If(decl.TypeParameters Is Nothing, 0, decl.TypeParameters.Count)
            If nparams <> argTypes.Count Then
                Fail(span, DiagnosticCodes.IRTypeMismatch, "data type '" & name & "' expects " & nparams.ToString() & " type argument(s), found " & argTypes.Count.ToString(), Nothing)
            End If
            Dim key = name & "<" & String.Join(",", argTypes.Select(Function(t) t.Describe())) & ">"
            Dim existing As AxType = Nothing
            If _resolvedGenericData.TryGetValue(key, existing) Then Return existing
            Dim ctors As New List(Of DataCtorInfo)()
            For ci As Integer = 0 To decl.Constructors.Count - 1
                Dim con = decl.Constructors(ci)
                Dim names As New List(Of String)()
                For Each fld In con.Fields
                    names.Add(If(fld.Name, ""))
                Next
                ctors.Add(New DataCtorInfo(con.Name, ci, names, New List(Of AxType)()))
            Next
            Dim dtype = AxType.DataOf(name, ctors)
            _resolvedGenericData(key) = dtype
            Dim saved As New Dictionary(Of String, AxType)(_typeParamBindings, StringComparer.Ordinal)
            Try
                For i As Integer = 0 To nparams - 1
                    _typeParamBindings(decl.TypeParameters(i)) = argTypes(i)
                Next
                For ci As Integer = 0 To decl.Constructors.Count - 1
                    Dim con = decl.Constructors(ci)
                    Dim info = ctors(ci)
                    For Each fld In con.Fields
                        Dim ft = ResolveType(fld.TypeAnnotation, fld.TypeAnnotation.Span, "field '" & fld.Name & "' of constructor '" & con.Name & "' of data '" & name & "'")
                        If ft.IsVoid Then Fail(fld.Span, DiagnosticCodes.IRUnsupported, "data field '" & fld.Name & "' must have a value type", Nothing)
                        If ft.IsVector Then Fail(fld.Span, DiagnosticCodes.IRUnsupported, "SIMD vectors cannot be stored in data fields", Nothing)
                        info.FieldTypes.Add(ft)
                    Next
                Next
                Return dtype
            Finally
                _typeParamBindings.Clear()
                For Each kv In saved
                    _typeParamBindings(kv.Key) = kv.Value
                Next
            End Try
        End Function

        Friend Function InferDataCtor(ctorName As String, expr As CallExprNode, scope As InferScope, expected As AxType) As AxType
            Dim ownerPair As KeyValuePair(Of String, Integer) = _dataConstructors(ctorName)
            Dim decl As DataDeclaration = _dataDecls(ownerPair.Key)
            Dim con = decl.Constructors(ownerPair.Value)
            If expected IsNot Nothing Then
                If expected.IsData AndAlso expected.FindDataCtor(ctorName) IsNot Nothing Then
                    Dim dc = expected.FindDataCtor(ctorName)
                    If expr.Arguments.Count <> dc.FieldTypes.Count Then
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "constructor '" & ctorName & "' expects " & dc.FieldTypes.Count.ToString() & " argument(s), found " & expr.Arguments.Count.ToString(), Nothing)
                    End If
                    For i As Integer = 0 To expr.Arguments.Count - 1
                        InferExprExpected(expr.Arguments(i), dc.FieldTypes(i), scope, "argument " & (i + 1).ToString() & " of constructor '" & ctorName & "'")
                    Next
                    _exprTypes(expr) = expected
                    Return expected
                End If
            End If
            If expr.Arguments.Count <> con.Fields.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "constructor '" & ctorName & "' expects " & con.Fields.Count.ToString() & " argument(s), found " & expr.Arguments.Count.ToString(), Nothing)
            End If
            Dim nparams = If(decl.TypeParameters Is Nothing, 0, decl.TypeParameters.Count)
            Dim argTypes As New List(Of AxType)()
            For Each ae In expr.Arguments
                Dim at = InferExpr(ae, scope)
                If at.IsVoid OrElse at.IsVector Then Fail(ae.Span, DiagnosticCodes.IRTypeMismatch, "constructor argument must be a value type", Nothing)
                argTypes.Add(at)
            Next
            Dim typeArgs As New List(Of AxType)()
            If nparams = 0 Then
                Dim emptyArgs As New List(Of AxType)()
                Dim dtype = InstantiateDataType(ownerPair.Key, emptyArgs, expr.Span, "constructor '" & ctorName & "'")
                Dim dc = dtype.FindDataCtor(ctorName)
                For i As Integer = 0 To argTypes.Count - 1
                    EnsureAssignable(dc.FieldTypes(i), argTypes(i), expr.Arguments(i).Span, "argument " & (i + 1).ToString() & " of constructor '" & ctorName & "'")
                Next
                Return dtype
            End If
            Dim bindings As New Dictionary(Of String, AxType)(StringComparer.Ordinal)
            For i As Integer = 0 To con.Fields.Count - 1
                If Not TryMatchTypeTemplate(con.Fields(i).TypeAnnotation, argTypes(i), decl.TypeParameters, bindings) Then
                    Fail(expr.Arguments(i).Span, DiagnosticCodes.IRTypeMismatch, "constructor argument " & (i + 1).ToString() & " has incompatible type " & argTypes(i).Describe() & " for '" & ctorName & "'", Nothing)
                End If
            Next
            For Each tp In decl.TypeParameters
                Dim bound As AxType = Nothing
                If Not bindings.TryGetValue(tp, bound) Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer type parameter '" & tp & "' of data '" & ownerPair.Key & "' from constructor '" & ctorName & "'", "annotate the binding with the full data type, e.g. (" & ownerPair.Key & " " & String.Join(" ", decl.TypeParameters) & ")")
                End If
                typeArgs.Add(bound)
            Next
            Dim dtypeGen = InstantiateDataType(ownerPair.Key, typeArgs, expr.Span, "constructor '" & ctorName & "'")
            Dim dcGen = dtypeGen.FindDataCtor(ctorName)
            For i As Integer = 0 To argTypes.Count - 1
                EnsureAssignable(dcGen.FieldTypes(i), argTypes(i), expr.Arguments(i).Span, "argument " & (i + 1).ToString() & " of constructor '" & ctorName & "'")
            Next
            Return dtypeGen
        End Function

        Private Sub NormalizeNamedArguments(ctorName As String, expr As CallExprNode, decl As RecordDeclaration)
            If expr.NamedArguments.Count = 0 Then Return
            Dim byName As New Dictionary(Of String, ExprNode)(StringComparer.Ordinal)
            For Each na In expr.NamedArguments
                If byName.ContainsKey(na.Name) Then
                    Fail(na.Value.Span, DiagnosticCodes.IRTypeMismatch,
                         "duplicate field '" & na.Name & "' in record constructor '" & ctorName & "'",
                         "give each field exactly once")
                End If
                If Not decl.Fields.Any(Function(f) String.Equals(f.Name, na.Name, StringComparison.Ordinal)) Then
                    Fail(na.Value.Span, DiagnosticCodes.IRTypeMismatch,
                         "record '" & ctorName & "' has no field '" & na.Name & "'",
                         "available fields: " & String.Join(", ", decl.Fields.Select(Function(f) f.Name)))
                End If
                byName(na.Name) = na.Value
            Next
            If byName.Count <> decl.Fields.Count Then
                Dim missing = decl.Fields.Where(Function(f) Not byName.ContainsKey(f.Name)).Select(Function(f) f.Name)
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                     "record constructor '" & ctorName & "' is missing field(s): " & String.Join(", ", missing),
                     "give every field by name")
            End If
            expr.Arguments.Clear()
            For Each f In decl.Fields
                expr.Arguments.Add(byName(f.Name))
            Next
            expr.NamedArguments.Clear()
        End Sub

        Private Function InferRecordFieldType(recType As AxType, fieldName As String, fieldSpan As SourceSpan) As AxType
            Dim idx = recType.FieldIndex(fieldName)
            If idx < 0 Then
                Fail(fieldSpan, DiagnosticCodes.IRTypeMismatch, "record '" & recType.RecordName & "' has no field '" & fieldName & "'", "available fields: " & String.Join(", ", recType.RecordFieldNames))
            End If
            Return recType.TupleElements(idx)
        End Function

        Friend Function InferRecordConstructor(ctorName As String, expr As CallExprNode, scope As InferScope) As AxType
            Dim decl As RecordDeclaration = Nothing
            If Not _recordDecls.TryGetValue(ctorName, decl) Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported, "record type '" & ctorName & "' is not defined", Nothing)
            End If
            NormalizeNamedArguments(ctorName, expr, decl)
            If decl.TypeParameters IsNot Nothing AndAlso decl.TypeParameters.Count > 0 Then
                If expr.Arguments.Count <> decl.Fields.Count Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                         "record '" & ctorName & "' expects " & decl.Fields.Count & " field argument(s), found " & expr.Arguments.Count,
                         "pass fields in declaration order: " & String.Join(", ", decl.Fields.Select(Function(f) f.Name)))
                End If
                Dim argTypes As New List(Of AxType)()
                For Each argExpr In expr.Arguments
                    Dim at = InferExpr(argExpr, scope)
                    If at.IsVoid OrElse at.IsVector Then Fail(argExpr.Span, DiagnosticCodes.IRTypeMismatch, "record field value must be a value type", Nothing)
                    argTypes.Add(at)
                Next
                Dim bindings As New Dictionary(Of String, AxType)(StringComparer.Ordinal)
                For i As Integer = 0 To decl.Fields.Count - 1
                    If Not TryMatchTypeTemplate(decl.Fields(i).TypeAnnotation, argTypes(i), decl.TypeParameters, bindings) Then
                        Fail(expr.Arguments(i).Span, DiagnosticCodes.IRTypeMismatch, "field '" & decl.Fields(i).Name & "' of generic record '" & ctorName & "' has an incompatible argument type " & argTypes(i).Describe(), Nothing)
                    End If
                Next
                Dim typeArgs As New List(Of AxType)()
                For Each tp In decl.TypeParameters
                    Dim bound As AxType = Nothing
                    If Not bindings.TryGetValue(tp, bound) Then
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                             "cannot infer type parameter '" & tp & "' of generic record '" & ctorName & "' from the constructor arguments",
                             "annotate the binding with the full record type, e.g. (" & ctorName & " " & String.Join(" ", decl.TypeParameters) & ")")
                    End If
                    typeArgs.Add(bound)
                Next
                Dim recTypeGen = InstantiateGenericRecord(ctorName, typeArgs, expr.Span, "record constructor")
                For i As Integer = 0 To expr.Arguments.Count - 1
                    EnsureAssignable(recTypeGen.TupleElements(i), argTypes(i), expr.Arguments(i).Span, "field '" & recTypeGen.RecordFieldNames(i) & "' of record '" & ctorName & "'")
                Next
                Return recTypeGen
            End If
            Dim recType = ResolveRecordType(ctorName, expr.Span, "record constructor")
            If expr.Arguments.Count <> recType.TupleElements.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                     "record '" & ctorName & "' expects " & recType.TupleElements.Count & " field argument(s), found " & expr.Arguments.Count,
                     "pass fields in declaration order: " & String.Join(", ", recType.RecordFieldNames))
            End If
            For i As Integer = 0 To expr.Arguments.Count - 1
                InferExprExpected(expr.Arguments(i), recType.TupleElements(i), scope, "field '" & recType.RecordFieldNames(i) & "' of record '" & ctorName & "'")
            Next
            Return recType
        End Function

        Private Function InferFieldAccess(expr As CallExprNode, fieldName As String, scope As InferScope) As AxType
            If expr.Arguments.Count <> 1 Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "field access '." & fieldName & "' requires exactly one record argument", Nothing)
            End If
            Dim recvType = InferExpr(expr.Arguments(0), scope)
            If recvType.IsData Then
                Dim foundType As AxType = Nothing
                For Each dc In recvType.DataConstructors
                    For fi As Integer = 0 To dc.FieldNames.Count - 1
                        If String.Equals(dc.FieldNames(fi), fieldName, StringComparison.Ordinal) Then
                            If foundType Is Nothing Then
                                foundType = dc.FieldTypes(fi)
                            ElseIf Not foundType.SameAs(dc.FieldTypes(fi)) Then
                                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "field access '." & fieldName & "' on data '" & recvType.Describe() & "' is ambiguous across constructors", Nothing)
                            End If
                        End If
                    Next
                Next
                If foundType Is Nothing Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "data type '" & recvType.Describe() & "' has no field '" & fieldName & "'", Nothing)
                End If
                Return foundType
            End If
            If Not recvType.IsRecord Then
                Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch,
                     "field access '." & fieldName & "' requires a record value, found " & recvType.Describe(),
                     "field accessors work only on record types declared with (record ...)")
            End If
            Return InferRecordFieldType(recvType, fieldName, expr.Span)
        End Function

        Private Sub InferAll()
            For Each form In _forms
                _currentFileName = FormFile(form)
                Dim defn = TryCast(form, DefnDeclaration)
                If defn IsNot Nothing Then InferFunctionBody(defn)
            Next

            For Each form In _forms
                _currentFileName = FormFile(form)
                Dim defDecl = TryCast(form, DefDeclaration)
                If defDecl IsNot Nothing Then
                    Dim g = _globals(defDecl.Name)
                    Dim valueType = InferExpr(defDecl.Value, New InferScope(Nothing))
                    EnsureAssignable(g.ValueType, valueType, defDecl.Value.Span, "value of def '" & defDecl.Name & "'")
                End If
            Next
            For Each form In _forms
                _currentFileName = FormFile(form)
                Dim expr = TryCast(form, ExprNode)
                If expr IsNot Nothing Then
                    InferExpr(expr, New InferScope(Nothing))
                End If
            Next
        End Sub

        Private Sub CheckDefinitionStructure(defn As DefnDeclaration)
            If _warnedDeepDefns.Contains(defn) Then Return
            _warnedDeepDefns.Add(defn)
            Dim lineCount = defn.Span.EndPosition.Line - defn.Span.Start.Line + 1
            Dim maxDepth As Integer = 0
            For Each bodyExpr In defn.Body
                Dim d = ExprNestingDepth(bodyExpr)
                If d > maxDepth Then maxDepth = d
            Next
            If lineCount > DeepDefinitionLineLimit OrElse maxDepth > DeepDefinitionNestingLimit Then
                _bag.AddWarning(DiagnosticCodes.DeepNestingWarning, defn.Span,
                                "definition '" & defn.Name & "' has " & lineCount.ToString(CultureInfo.InvariantCulture) &
                                " line(s) and nesting depth " & maxDepth.ToString(CultureInfo.InvariantCulture) & "; split it",
                                "extract helper functions or replace nested let chains with one let using rebind, do or block")
            End If
        End Sub

        Private Shared Function ExprNestingDepth(e As ExprNode) As Integer
            If e Is Nothing Then Return 0
            Dim childMax As Integer = 0
            AstTraversal.ForEachChildExpr(e, Sub(child)
                                                   Dim d = ExprNestingDepth(child)
                                                   If d > childMax Then childMax = d
                                               End Sub)
            Return childMax + 1
        End Function

        Private Sub InferFunctionBody(defn As DefnDeclaration)
            CheckDefinitionStructure(defn)
            Dim sig = _functions(defn.Name)
            Dim scope As New InferScope(Nothing)
            For i As Integer = 0 To defn.Parameters.Count - 1
                Dim p = defn.Parameters(i)
                If scope.Vars.ContainsKey(p.Name) Then
                    Fail(p.Span, DiagnosticCodes.DuplicateBinding, "duplicate parameter name '" & p.Name & "'", "parameter names must be unique")
                End If
                CheckLocalShadowing(p.Name, p.Span, Nothing, "parameter")
                scope.Vars(p.Name) = sig.ParameterTypes(i)
            Next
            Dim bodyType As AxType = AxType.UnitType
            For bi As Integer = 0 To defn.Body.Count - 1
                If bi = defn.Body.Count - 1 Then
                    bodyType = InferExprExpected(defn.Body(bi), sig.ReturnType, scope, "return value of '" & defn.Name & "'")
                Else
                    bodyType = InferExpr(defn.Body(bi), scope)
                End If
            Next
            Dim lastSpan = If(defn.Body.Count > 0, defn.Body(defn.Body.Count - 1).Span, defn.Span)
            EnsureAssignable(sig.ReturnType, bodyType, lastSpan, "return value of '" & defn.Name & "'")
        End Sub

        Private Function InferExprList(list As List(Of ExprNode), scope As InferScope) As AxType
            Dim last As AxType = AxType.UnitType
            For Each expr In list
                last = InferExpr(expr, scope)
            Next
            Return last
        End Function

        Private Function TypeOfExpr(expr As ExprNode) As AxType
            Dim t As AxType = Nothing
            If _exprTypes.TryGetValue(expr, t) Then Return t
            Throw New InvalidOperationException("internal error: expression has no inferred type: " & expr.GetType().Name)
        End Function

        Private Function InferExpr(expr As ExprNode, scope As InferScope) As AxType
            Dim result As AxType = AxType.BottomType

            If TypeOf expr Is ErrorExprNode Then
                Fail(expr.Span, DiagnosticCodes.IRCompileFailure, "cannot compile an error expression", "fix parse errors first")
            ElseIf TypeOf expr Is UnitLiteralExprNode Then
                result = AxType.UnitType
            ElseIf TypeOf expr Is IntegerLiteralExprNode Then
                result = InferIntegerLiteral(DirectCast(expr, IntegerLiteralExprNode))
            ElseIf TypeOf expr Is DecimalLiteralExprNode Then
                result = InferDecimalLiteral(DirectCast(expr, DecimalLiteralExprNode))
            ElseIf TypeOf expr Is StringLiteralExprNode Then
                result = AxType.StrType
            ElseIf TypeOf expr Is CharLiteralExprNode Then
                result = AxType.CharType
            ElseIf TypeOf expr Is BoolLiteralExprNode Then
                result = AxType.BoolType
            ElseIf TypeOf expr Is NameExprNode Then
                result = InferName(DirectCast(expr, NameExprNode), scope)
            ElseIf TypeOf expr Is CallExprNode Then
                result = InferCall(DirectCast(expr, CallExprNode), scope)
            ElseIf TypeOf expr Is IfExprNode Then
                result = InferIf(DirectCast(expr, IfExprNode), scope)
            ElseIf TypeOf expr Is WhenExprNode Then
                result = InferWhen(DirectCast(expr, WhenExprNode), scope)
            ElseIf TypeOf expr Is DoExprNode Then
                result = InferDo(DirectCast(expr, DoExprNode), scope)
            ElseIf TypeOf expr Is BlockExprNode Then
                result = InferBlock(DirectCast(expr, BlockExprNode), scope)
            ElseIf TypeOf expr Is ReturnFromExprNode Then
                result = InferReturnFrom(DirectCast(expr, ReturnFromExprNode), scope)
            ElseIf TypeOf expr Is TrapExprNode Then
                result = InferTrap(DirectCast(expr, TrapExprNode), scope)
            ElseIf TypeOf expr Is LetExprNode Then
                result = InferLet(DirectCast(expr, LetExprNode), scope)
            ElseIf TypeOf expr Is FnExprNode Then
                result = InferFnExpr(DirectCast(expr, FnExprNode), scope)
            ElseIf TypeOf expr Is LoopExprNode Then
                result = InferLoop(DirectCast(expr, LoopExprNode), scope)
            ElseIf TypeOf expr Is RecurExprNode Then
                result = InferRecur(DirectCast(expr, RecurExprNode), scope)
            ElseIf TypeOf expr Is ForExprNode Then
                result = InferFor(DirectCast(expr, ForExprNode), scope)
            ElseIf TypeOf expr Is ForCollectExprNode Then
                result = InferForCollect(DirectCast(expr, ForCollectExprNode), scope)
            ElseIf TypeOf expr Is WhileExprNode Then
                result = InferWhile(DirectCast(expr, WhileExprNode), scope)
            ElseIf TypeOf expr Is MatchExprNode Then
                result = InferMatchExpr(DirectCast(expr, MatchExprNode), scope)
            ElseIf TypeOf expr Is CondExprNode Then
                result = InferCond(DirectCast(expr, CondExprNode), scope)
            ElseIf TypeOf expr Is LogicalExprNode Then
                result = InferLogical(DirectCast(expr, LogicalExprNode), scope)
            ElseIf TypeOf expr Is AtExprNode Then
                result = InferAt(DirectCast(expr, AtExprNode), scope)
            ElseIf TypeOf expr Is SetExprNode Then
                result = InferSet(DirectCast(expr, SetExprNode), scope)
            ElseIf TypeOf expr Is VecLiteralExprNode Then
                result = InferVecLiteral(DirectCast(expr, VecLiteralExprNode), Nothing, scope)
            ElseIf TypeOf expr Is MapLiteralExprNode Then
                result = InferMapLiteral(DirectCast(expr, MapLiteralExprNode), Nothing, scope)
            ElseIf TypeOf expr Is SetLiteralExprNode Then
                result = InferSetLiteral(DirectCast(expr, SetLiteralExprNode), Nothing, scope)
            Else
                Fail(expr.Span, DiagnosticCodes.IRUnsupported, "unsupported expression '" & expr.GetType().Name & "' in LLVM backend", Nothing)
            End If

            _exprTypes(expr) = result
            Return result
        End Function

        Private Function InferIntegerLiteral(expr As IntegerLiteralExprNode) As AxType
            Dim suffix = If(expr.Suffix, String.Empty).ToLowerInvariant()
            Dim irType As IRType
            Dim tag As String
            Select Case suffix
                Case ""
                    irType = IRType.I64
                    tag = "Int"
                Case "i64"
                    irType = IRType.I64
                    tag = "I64"
                Case "u64"
                    irType = IRType.I64
                    tag = "U64"
                Case "i8"
                    irType = IRType.I8
                    tag = "I8"
                Case "u8"
                    irType = IRType.I8
                    tag = "U8"
                Case "i16"
                    irType = IRType.I16
                    tag = "I16"
                Case "u16"
                    irType = IRType.I16
                    tag = "U16"
                Case "i32"
                    irType = IRType.I32
                    tag = "I32"
                Case "u32"
                    irType = IRType.I32
                    tag = "U32"
                Case Else
                    Fail(expr.Span, DiagnosticCodes.IRUnsupported, "integer suffix '" & suffix & "' is not supported by the LLVM backend", Nothing)
                    irType = IRType.I64
                    tag = "Int"
            End Select

            If tag = "Int" Then
                Return AxType.IntegerType(irType, tag)
            End If
            Dim bits = irType.BitWidth
            Dim minValue As BigInteger
            Dim maxValue As BigInteger
            If tag.StartsWith("U", StringComparison.Ordinal) Then
                minValue = BigInteger.Zero
                maxValue = (BigInteger.One << bits) - 1
            ElseIf bits = 64 Then
                minValue = BigInteger.Parse("-9223372036854775808")
                maxValue = BigInteger.Parse("9223372036854775807")
            Else
                minValue = -(BigInteger.One << (bits - 1))
                maxValue = (BigInteger.One << (bits - 1)) - 1
            End If
            If expr.Value < minValue OrElse expr.Value > maxValue Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported,
                     "integer literal " & expr.RawText & " is outside the range of " & tag,
                     "write a literal within the range of its fixed-width suffix, or drop the suffix to use arbitrary-precision Int")
            End If
            Return AxType.IntegerType(irType, tag)
        End Function

        Private Function InferDecimalLiteral(expr As DecimalLiteralExprNode) As AxType
            Dim suffix = If(expr.Suffix, String.Empty).ToLowerInvariant()
            If suffix = "f32" Then Return AxType.FloatType(IRType.Float)
            Return AxType.FloatType(IRType.Double)
        End Function

        Private Function InferName(expr As NameExprNode, scope As InferScope) As AxType
            Dim lookupName = expr.Text
            If expr.Kind = IdentifierKind.Qualified AndAlso Not String.IsNullOrEmpty(expr.MemberName) Then
                lookupName = expr.MemberName
            End If
            If expr.Kind = IdentifierKind.ValueIdentifier OrElse expr.Kind = IdentifierKind.Qualified Then
                Dim localType As AxType = Nothing
                If scope.TryLookup(lookupName, localType) Then Return localType
                Dim g As GlobalBinding = Nothing
                If _globals.TryGetValue(lookupName, g) Then Return g.ValueType
                Dim sig As FunctionSignature = Nothing
                If _functions.TryGetValue(lookupName, sig) Then
                    Dim ft = AxType.FunctionOf(sig.ParameterTypes, sig.ReturnType)
                    _exprFunctionTargets(expr) = "top:" & sig.Name
                    Return ft
                End If
                Select Case lookupName
                    Case "pi" : Return AxType.FloatType(IRType.Double)
                    Case "inf" : Return AxType.FloatType(IRType.Double)
                    Case "nan" : Return AxType.FloatType(IRType.Double)
                End Select
                Fail(expr.Span, DiagnosticCodes.IRUndefinedName, "undefined variable '" & expr.Text & "'", "bind it with let/loop/defn parameters or declare a top-level def")
                Return AxType.BottomType
            End If
            If expr.Kind = IdentifierKind.TypeOrConstructor Then
                If FindPolyIdentity(expr.Text, scope) IsNot Nothing Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "polymorphic function '" & expr.Text & "' can only be called directly or passed where a function type is expected", "annotate a concrete function type binding or call it directly")
                End If
                If _dataConstructors.ContainsKey(expr.Text) AndAlso Not IsBuiltinConstructorName(expr.Text) Then
                    Dim cpair = _dataConstructors(expr.Text)
                    Dim ddecl = _dataDecls(cpair.Key)
                    If ddecl.TypeParameters Is Nothing OrElse ddecl.TypeParameters.Count = 0 Then
                        Dim dtype0 = InstantiateDataType(cpair.Key, New List(Of AxType)(), expr.Span, "constructor '" & expr.Text & "'")
                        Dim dc0 = dtype0.FindDataCtor(expr.Text)
                        If dc0 IsNot Nothing AndAlso dc0.FieldTypes.Count = 0 Then Return dtype0
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "data constructor '" & expr.Text & "' requires " & dc0.FieldTypes.Count.ToString() & " argument(s)", "apply it as (" & expr.Text & " ...)")
                    End If
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the type arguments of constructor '" & expr.Text & "' without context", "annotate the binding or pass it where a concrete data type is expected")
                End If
                Select Case expr.Text
                    Case "Lt", "Eq", "Gt"
                        Return AxType.OrderingType
                    Case "None"
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the type of None without an expected (Opt T) type",
                             "annotate the binding or pass None where (Opt T) is expected")
                    Case "Nil"
                        Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "cannot infer the type of Nil without an expected (List T) type",
                             "annotate the binding or pass Nil where (List T) is expected")
                    Case Else
                        If IsBuiltinConstructorName(expr.Text) Then
                            Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "constructor '" & expr.Text & "' must be applied to its field arguments", Nothing)
                        End If
                        If _recordDecls.ContainsKey(expr.Text) Then
                            Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "record constructor '" & expr.Text & "' must be applied to its field arguments", "write (" & expr.Text & " field1 field2 ...) in declaration order")
                        End If
                End Select
            End If
            Fail(expr.Span, DiagnosticCodes.IRUnsupported,
                 "only value identifiers, constructors and function names are supported as value expressions (found " & expr.Kind.ToString() & " '" & expr.Text & "')",
                 "symbolic operators can be used as values only where a concrete function type is expected")
            Return AxType.BottomType
        End Function

        Friend Shared Function IsBuiltinConstructorName(name As String) As Boolean
            Select Case name
                Case "Some", "None", "Ok", "Err", "Nil", "Cons"
                    Return True
            End Select
            Return False
        End Function

        Private Function InferCall(expr As CallExprNode, scope As InferScope) As AxType
            If expr.NamedArguments.Count > 0 Then
                Dim namedCtor = ConstructorCallName(expr.Callee)
                If namedCtor Is Nothing OrElse Not _recordDecls.ContainsKey(namedCtor) Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                         "named arguments are only allowed in record constructors",
                         "records construct as (Record :field value ...); other calls take positional arguments")
                End If
            End If
            Dim name = DirectCastName(expr.Callee)
            If name IsNot Nothing AndAlso FindPolyIdentity(name, scope) IsNot Nothing Then
                Dim polyFn = FindPolyIdentity(name, scope)
                If expr.Arguments.Count <> polyFn.Parameters.Count Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "polymorphic function '" & name & "' expects " & polyFn.Parameters.Count.ToString() & " argument(s), found " & expr.Arguments.Count.ToString(), Nothing)
                End If
                Dim argTypes As New List(Of AxType)()
                For Each a In expr.Arguments
                    argTypes.Add(InferExpr(a, scope))
                Next
                Dim cloneFn = DirectCast(AstCloner.CloneExpr(polyFn), FnExprNode)
                Dim fnT = InferFnArgWithParams(cloneFn, argTypes, scope, "call to polymorphic function '" & name & "'")
                _polyCallClones(expr) = cloneFn
                Return fnT.FunctionReturn
            End If
            Dim fieldCallee = TryCast(expr.Callee, NameExprNode)
            If name Is Nothing AndAlso fieldCallee IsNot Nothing AndAlso fieldCallee.Kind = IdentifierKind.FieldAccessor Then
                If fieldCallee.Text.Length > 1 Then
                    Return InferFieldAccess(expr, fieldCallee.Text.Substring(1), scope)
                End If
            End If
            If name Is Nothing Then
                Dim ctorName = ConstructorCallName(expr.Callee)
                If ctorName IsNot Nothing Then
                    If _recordDecls.ContainsKey(ctorName) Then
                        Return InferRecordConstructor(ctorName, expr, scope)
                    End If
                    Return InferBuiltinConstructorCall(ctorName, expr, scope)
                End If
                Dim calleeType = InferExpr(expr.Callee, scope)
                If Not calleeType.IsFunction Then
                    Fail(expr.Span, DiagnosticCodes.IRUnsupported,
                         "call target is not a function (found " & calleeType.Describe() & ")",
                         "functions are called directly by name or through a value of function type (-> ...)")
                End If
                If expr.Arguments.Count <> calleeType.FunctionParameters.Count Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                         "function value expects " & calleeType.FunctionParameters.Count.ToString() & " argument(s), found " & expr.Arguments.Count.ToString(), Nothing)
                End If
                For i As Integer = 0 To expr.Arguments.Count - 1
                    InferExprExpected(expr.Arguments(i), calleeType.FunctionParameters(i), scope, "argument " & (i + 1).ToString() & " of function value")
                Next
                Return calleeType.FunctionReturn
            End If

            Dim varFnType As AxType = Nothing
            If scope.TryLookup(name, varFnType) AndAlso varFnType.IsFunction Then
                Return InferClosureCallExpr(expr, varFnType, scope)
            End If
            Dim globalFn As GlobalBinding = Nothing
            If _globals.TryGetValue(name, globalFn) AndAlso globalFn.ValueType.IsFunction Then
                InferExpr(expr.Callee, scope)
                Return InferClosureCallExpr(expr, globalFn.ValueType, scope)
            End If

            Dim stdResult As AxType = Nothing
            If TryInferStdCall(name, expr, scope, stdResult) Then Return stdResult

            Dim simdResult As AxType = Nothing
            If TryInferSimdCall(name, expr, scope, simdResult) Then Return simdResult

            Select Case name
                Case "+", "-", "*"
                    Return InferArithmetic(name, expr, scope)
                Case "/"
                    Return InferFloatDivision(expr, scope)
                Case "div", "mod"
                    Return InferIntegerDivMod(name, expr, scope)
                Case "min", "max"
                    Return InferMinMax(name, expr, scope)
                Case "abs", "neg"
                    Return InferUnaryNumeric(name, expr, scope)
                Case "=", "!=", "<", "<=", ">", ">="
                    Return InferComparison(name, expr, scope)
                Case "not", "xor"
                    Return InferBooleanBuiltin(name, expr, scope)
                Case "toF64"
                    Return InferToF64(expr, scope)
                Case "toInt"
                    Return InferToInt(expr, scope)
                Case "toRat"
                    If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "toRat requires exactly one argument", Nothing)
                    Dim rt = InferExpr(expr.Arguments(0), scope)
                    If Not (rt.IsRat OrElse IsBigIntType(rt) OrElse rt.IsFloat) Then
                        Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, "toRat requires Int, Rat or F64, found " & rt.Describe(), Nothing)
                    End If
                    Return AxType.RatType
                Case "even?", "odd?"
                    Return InferParity(name, expr, scope)
                Case "println", "print"
                    Return InferPrint(name, expr, scope)
                Case "read_int"
                    If expr.Arguments.Count <> 0 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "read_int takes no arguments", Nothing)
                    Return AxType.IntegerType(IRType.I64)
                Case "panic"
                    If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "panic takes exactly one Str argument", Nothing)
                    Dim argT = InferExpr(expr.Arguments(0), scope)
                    EnsureAssignable(AxType.StrType, argT, expr.Arguments(0).Span, "panic argument")
                    WarnPanic(expr.Span)
                    Return AxType.BottomType
                Case "assert!"
                    If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "assert! takes exactly one Bool argument", Nothing)
                    Dim argT = InferExpr(expr.Arguments(0), scope)
                    EnsureAssignable(AxType.BoolType, argT, expr.Arguments(0).Span, "assert! condition")
                    Return AxType.UnitType
            End Select

            Dim sig As FunctionSignature = Nothing
            If Not _functions.TryGetValue(name, sig) Then
                Fail(expr.Span, DiagnosticCodes.IRUndefinedName, "undefined function '" & name & "'", "define it with defn or use a supported prelude builtin")
            End If
            If expr.Arguments.Count <> sig.ParameterTypes.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                     "function '" & name & "' expects " & sig.ParameterTypes.Count & " argument(s), found " & expr.Arguments.Count,
                     "check the defn signature")
            End If
            For i As Integer = 0 To expr.Arguments.Count - 1
                InferExprExpected(expr.Arguments(i), sig.ParameterTypes(i), scope, "argument " & (i + 1).ToString() & " of '" & name & "'")
            Next
            Return sig.ReturnType
        End Function

        Private Function InferClosureCallExpr(expr As CallExprNode, fnType As AxType, scope As InferScope) As AxType
            If expr.Arguments.Count <> fnType.FunctionParameters.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                     "function value expects " & fnType.FunctionParameters.Count.ToString() & " argument(s), found " & expr.Arguments.Count.ToString(), Nothing)
            End If
            For i As Integer = 0 To expr.Arguments.Count - 1
                InferExprExpected(expr.Arguments(i), fnType.FunctionParameters(i), scope, "argument " & (i + 1).ToString() & " of function value")
            Next
            Return fnType.FunctionReturn
        End Function

        Private Shared Function ConstructorCallName(node As ExprNode) As String
            Dim n = TryCast(node, NameExprNode)
            If n IsNot Nothing AndAlso n.Kind = IdentifierKind.TypeOrConstructor Then Return n.Text
            Return Nothing
        End Function

        Private Function DirectCastName(node As ExprNode) As String
            Dim n = TryCast(node, NameExprNode)
            If n IsNot Nothing AndAlso (n.Kind = IdentifierKind.ValueIdentifier OrElse n.Kind = IdentifierKind.Symbolic) Then Return n.Text
            Return Nothing
        End Function

        Private Function InferArithmetic(name As String, expr As CallExprNode, scope As InferScope) As AxType
            If name = "-" Then
                If expr.Arguments.Count < 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "- requires at least one argument", Nothing)
            Else
                If expr.Arguments.Count < 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires at least two arguments", Nothing)
            End If
            Dim t As AxType = Nothing
            For Each arg In expr.Arguments
                Dim at = InferExpr(arg, scope)
                If Not IsSimdScalarOrVector(at) Then
                    Fail(arg.Span, DiagnosticCodes.IRTypeMismatch, "argument of '" & name & "' must be numeric or a numeric SIMD vector, found " & at.Describe(), Nothing)
                End If
                If t Is Nothing Then
                    t = at
                ElseIf Not t.SameAs(at) Then
                    If Not t.IsVector AndAlso Not at.IsVector AndAlso ((t.IsRat AndAlso IsBigIntType(at)) OrElse (at.IsRat AndAlso IsBigIntType(t))) Then
                        t = AxType.RatType
                    Else
                        Fail(arg.Span, DiagnosticCodes.IRTypeMismatch, "mixed numeric types in '" & name & "': " & t.Describe() & " and " & at.Describe(), "only Int and Rat promote exactly to Rat; use a splat builtin to broadcast scalars")
                    End If
                End If
            Next
            Return t
        End Function

        Private Function InferFloatDivision(expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "/ requires exactly two arguments", Nothing)
            Dim a = InferExpr(expr.Arguments(0), scope)
            Dim b = InferExpr(expr.Arguments(1), scope)
            Dim aFloat = a.IsFloat OrElse (a.IsVector AndAlso a.LaneType IsNot Nothing AndAlso a.LaneType.IsFloat)
            Dim bFloat = b.IsFloat OrElse (b.IsVector AndAlso b.LaneType IsNot Nothing AndAlso b.LaneType.IsFloat)
            If aFloat AndAlso bFloat Then
                EnsureAssignable(a, b, expr.Arguments(1).Span, "right operand of '/'")
                Return a
            End If
            If a.IsVector OrElse b.IsVector Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "'/' requires matching float vectors or scalar numeric operands", Nothing)
            End If
            Dim aOk = a.IsRat OrElse IsBigIntType(a)
            Dim bOk = b.IsRat OrElse IsBigIntType(b)
            If aOk AndAlso bOk Then Return AxType.RatType
            Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                 "'/' requires F32/F64 pairs or Int/Rat operands, found " & a.Describe() & " and " & b.Describe(),
                 "use (div a b) for integer Euclidean division or toF64 for floating point")
            Return AxType.RatType
        End Function

        Private Function InferIntegerDivMod(name As String, expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires exactly two arguments", Nothing)
            Dim a = InferExpr(expr.Arguments(0), scope)
            Dim b = InferExpr(expr.Arguments(1), scope)
            If a.IsVector OrElse b.IsVector Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported, name & " on SIMD vectors is not supported by the LLVM backend",
                     "use F32/F64 SIMD vector arithmetic with '/', or extract lanes with at and use scalar " & name)
            End If
            If Not a.IsInteger OrElse Not b.IsInteger Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires integer operands", Nothing)
            End If
            EnsureAssignable(a, b, expr.Arguments(1).Span, "right operand of '" & name & "'")
            Return a
        End Function

        Private Function InferMinMax(name As String, expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count < 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires at least two arguments", Nothing)
            Dim t As AxType = Nothing
            For Each arg In expr.Arguments
                Dim at = InferExpr(arg, scope)
                If Not IsSimdScalarOrVector(at) Then Fail(arg.Span, DiagnosticCodes.IRTypeMismatch, name & " requires numeric or numeric SIMD vector arguments, found " & at.Describe(), Nothing)
                If t Is Nothing Then
                    t = at
                ElseIf Not t.SameAs(at) AndAlso Not t.IsVector AndAlso Not at.IsVector AndAlso
                       ((t.IsRat AndAlso IsBigIntType(at)) OrElse (at.IsRat AndAlso IsBigIntType(t))) Then
                    t = AxType.RatType
                Else
                    EnsureAssignable(t, at, arg.Span, "argument of '" & name & "'")
                End If
            Next
            Return t
        End Function

        Private Function InferUnaryNumeric(name As String, expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires exactly one argument", Nothing)
            Dim t = InferExpr(expr.Arguments(0), scope)
            If Not IsSimdScalarOrVector(t) Then Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, name & " requires a numeric or numeric SIMD vector argument, found " & t.Describe(), Nothing)
            Return t
        End Function

        Private Function InferComparison(name As String, expr As CallExprNode, scope As InferScope) As AxType
            If name = "!=" Then
                If expr.Arguments.Count <> 2 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "!= accepts exactly two arguments", "use (not (= a b)) for equality")
            ElseIf expr.Arguments.Count < 2 Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires at least two arguments", Nothing)
            End If

            Dim t As AxType = Nothing
            For Each arg In expr.Arguments
                Dim at = InferExpr(arg, scope)
                If t Is Nothing Then
                    t = at
                ElseIf Not t.SameAs(at) AndAlso Not t.IsVector AndAlso Not at.IsVector AndAlso
                       ((t.IsRat AndAlso IsBigIntType(at)) OrElse (at.IsRat AndAlso IsBigIntType(t))) Then
                    t = AxType.RatType
                Else
                    EnsureAssignable(t, at, arg.Span, "chained comparison '" & name & "'")
                End If
            Next

            If t.IsVector Then
                If expr.Arguments.Count <> 2 Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "SIMD comparison '" & name & "' requires exactly two operands",
                         "SIMD comparisons return a mask vector; combine masks with vsel instead of chaining")
                End If
                If Not t.IsVectorNumeric Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "comparison '" & name & "' requires numeric SIMD lanes, found " & t.Describe(),
                         "extract mask lanes with (at mask index) to inspect them")
                End If
                Return AxType.VectorOf(AxType.BoolType, t.LaneCount)
            End If

            If t.IsBool AndAlso name <> "=" AndAlso name <> "!=" Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Bool supports only = and != comparisons", Nothing)
            End If
            EnsureStdComparable(t, expr.Span, "comparison '" & name & "'")
            Return AxType.BoolType
        End Function

        Private Function InferBooleanBuiltin(name As String, expr As CallExprNode, scope As InferScope) As AxType
            Dim expected = If(name = "not", 1, 2)
            If expr.Arguments.Count <> expected Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires exactly " & expected & " argument(s)", Nothing)
            For Each arg In expr.Arguments
                Dim at = InferExpr(arg, scope)
                EnsureAssignable(AxType.BoolType, at, arg.Span, "argument of '" & name & "'")
            Next
            Return AxType.BoolType
        End Function

        Private Function InferToF64(expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "toF64 requires exactly one argument", Nothing)
            Dim t = InferExpr(expr.Arguments(0), scope)
            If t.IsVector Then
                If Not t.IsVectorNumeric Then Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, "toF64 requires a numeric argument, found " & t.Describe(), Nothing)
                Return AxType.VectorOf(AxType.FloatType(IRType.Double), t.LaneCount)
            End If
            If Not t.IsNumeric Then Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, "toF64 requires a numeric argument, found " & t.Describe(), Nothing)
            Return AxType.FloatType(IRType.Double)
        End Function

        Private Function InferToInt(expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "toInt requires exactly one argument", Nothing)
            Dim t = InferExpr(expr.Arguments(0), scope)
            If t.IsVector Then
                Fail(expr.Arguments(0).Span, DiagnosticCodes.IRUnsupported, "toInt on SIMD vectors is not supported by the LLVM backend",
                     "convert scalar lanes with (at v i), or use toF64/toF32 for vector conversions")
            End If
            If Not t.IsNumeric Then Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, "toInt requires a numeric argument", Nothing)
            Return AxType.IntegerType(IRType.I64)
        End Function

        Private Function InferParity(name As String, expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count <> 1 Then Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " requires exactly one argument", Nothing)
            Dim t = InferExpr(expr.Arguments(0), scope)
            If Not t.IsInteger Then Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, name & " requires an integer argument", Nothing)
            Return AxType.BoolType
        End Function

        Private Function InferPrint(name As String, expr As CallExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count > 1 Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, name & " currently accepts at most one argument in the LLVM backend", Nothing)
            End If
            If expr.Arguments.Count = 1 Then
                Dim at = InferExpr(expr.Arguments(0), scope)
                If at.IsFloat Then
                    Fail(expr.Arguments(0).Span, DiagnosticCodes.IRUnsupported, name & " of F64/F32 values is not supported by the LLVM backend yet", "print Int, Bool or Str values")
                End If
                If Not (at.IsInteger OrElse at.IsBool OrElse at.IsStr) Then
                    Fail(expr.Arguments(0).Span, DiagnosticCodes.IRTypeMismatch, name & " requires an Int, Bool or Str argument, found " & at.Describe(), Nothing)
                End If
            End If
            Return AxType.UnitType
        End Function

        Private Function InferIf(expr As IfExprNode, scope As InferScope) As AxType
            Dim ct = InferExpr(expr.Condition, scope)
            EnsureAssignable(AxType.BoolType, ct, expr.Condition.Span, "if condition")
            Dim t1 = InferExpr(expr.ThenBranch, scope)
            Dim t2 = InferExpr(expr.ElseBranch, scope)
            Return JoinTypes(t1, t2, expr.Span, "if branches")
        End Function

        Private Function InferWhen(expr As WhenExprNode, scope As InferScope) As AxType
            Dim ct = InferExpr(expr.Condition, scope)
            EnsureAssignable(AxType.BoolType, ct, expr.Condition.Span, "when condition")
            InferExprList(expr.Body, scope)
            Return AxType.UnitType
        End Function

        Private Function InferWhile(expr As WhileExprNode, scope As InferScope) As AxType
            Dim ct = InferExpr(expr.Condition, scope)
            EnsureAssignable(AxType.BoolType, ct, expr.Condition.Span, "while condition")
            InferExprList(expr.Body, scope)
            Return AxType.UnitType
        End Function

        Private Function InferCond(expr As CondExprNode, scope As InferScope) As AxType
            Dim resultType As AxType = Nothing
            For Each clause In expr.Clauses
                Dim ct = InferExpr(clause.Condition, scope)
                EnsureAssignable(AxType.BoolType, ct, clause.Condition.Span, "cond condition")
                Dim rt = InferExpr(clause.Result, scope)
                If resultType Is Nothing Then
                    resultType = rt
                Else
                    resultType = JoinTypes(resultType, rt, clause.Result.Span, "cond branches")
                End If
            Next
            Dim elseT = InferExpr(expr.ElseBody, scope)
            If resultType Is Nothing Then Return elseT
            Return JoinTypes(resultType, elseT, expr.ElseBody.Span, "cond branches")
        End Function

        Private Function InferLogical(expr As LogicalExprNode, scope As InferScope) As AxType
            For Each operand In expr.Operands
                Dim ot = InferExpr(operand, scope)
                EnsureAssignable(AxType.BoolType, ot, operand.Span, "logical operand")
            Next
            Return AxType.BoolType
        End Function

        Private Function InferAt(expr As AtExprNode, scope As InferScope) As AxType
            If expr.Arguments.Count < 1 Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "at requires at least one argument", "examples: (at arr i), (at str i), (at map key), (at ref)")
            End If
            Dim current = InferExpr(expr.Arguments(0), scope)
            If expr.Arguments.Count = 1 Then
                If current.IsRef Then Return current.ElementType
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "at requires an index for " & current.Describe() & " (only Ref allows (at r))", Nothing)
            End If
            For k As Integer = 1 To expr.Arguments.Count - 1
                current = InferIndexStep(current, expr.Arguments(k), expr.Span, scope)
            Next
            Return current
        End Function

        Private Function InferIndexStep(baseType As AxType, indexExpr As ExprNode, exprSpan As SourceSpan, scope As InferScope) As AxType
            If baseType.IsVector Then
                Dim laneLiteral = TryCast(indexExpr, IntegerLiteralExprNode)
                If laneLiteral Is Nothing Then
                    Fail(indexExpr.Span, DiagnosticCodes.IRTypeMismatch,
                         "at on a SIMD vector requires a compile-time integer literal lane index",
                         "use a constant lane index in [0, " & (baseType.LaneCount - 1).ToString() & "]")
                End If
                Dim laneType = InferExpr(indexExpr, scope)
                If Not laneType.IsInteger Then
                    Fail(indexExpr.Span, DiagnosticCodes.IRTypeMismatch, "SIMD lane index must be an integer literal, found " & laneType.Describe(), Nothing)
                End If
                If laneLiteral.Value < 0 OrElse laneLiteral.Value > baseType.LaneCount - 1 Then
                    Fail(indexExpr.Span, DiagnosticCodes.IRTypeMismatch,
                         "SIMD lane index " & laneLiteral.RawText & " is out of range for a " & baseType.LaneCount.ToString() & "-lane vector",
                         "use a constant lane index in [0, " & (baseType.LaneCount - 1).ToString() & "]")
                End If
                Return baseType.LaneType
            End If
            If baseType.IsVec OrElse baseType.IsArray Then
                Dim idxType = InferExpr(indexExpr, scope)
                RequireArrayIndex(idxType, indexExpr.Span, "at index")
                Return baseType.ElementType
            End If
            If baseType.IsStr Then
                Dim idxType = InferExpr(indexExpr, scope)
                RequireArrayIndex(idxType, indexExpr.Span, "at string index")
                Return AxType.CharType
            End If
            If baseType.IsBytes Then
                Dim idxType = InferExpr(indexExpr, scope)
                RequireArrayIndex(idxType, indexExpr.Span, "at bytes index")
                Return AxType.IntegerType(IRType.I8)
            End If
            If baseType.IsMap Then
                Dim keyType = InferExprExpected(indexExpr, baseType.ElementType, scope, "map key lookup")
                Return baseType.ValueType
            End If
            If baseType.IsTuple Then
                Dim lit = TryCast(indexExpr, IntegerLiteralExprNode)
                If lit Is Nothing Then
                    Fail(indexExpr.Span, DiagnosticCodes.IRTypeMismatch, "at on a Tuple requires a compile-time integer literal index", Nothing)
                End If
                InferExpr(indexExpr, scope)
                If lit.Value < 0 OrElse lit.Value >= baseType.TupleElements.Count Then
                    Fail(indexExpr.Span, DiagnosticCodes.IRTypeMismatch, "tuple index " & lit.RawText & " is out of range", Nothing)
                End If
                If baseType.TupleElements.Count >= 3 AndAlso _warnedTupleIndexSpans.Add(indexExpr.Span) Then
                    _bag.AddWarning(DiagnosticCodes.TupleLiteralIndexWarning, indexExpr.Span,
                                    "literal index " & lit.RawText & " into a " & baseType.TupleElements.Count.ToString(CultureInfo.InvariantCulture) & "-tuple; use a record",
                                    "define a record with named fields and access (.field r); positional indices are silent traps")
                End If
                Return baseType.TupleElements(CInt(lit.Value))
            End If
            If baseType.IsOpt Then
                Fail(exprSpan, DiagnosticCodes.IRTypeMismatch, "Opt values are not indexable; use match or at on the contained value", Nothing)
            End If
            If baseType.IsRecord Then
                Fail(exprSpan, DiagnosticCodes.IRTypeMismatch, "record " & baseType.RecordName & " is not indexable with at; use field access (.field r)", "records are accessed by field name, e.g. (.x r)")
            End If
            Fail(exprSpan, DiagnosticCodes.IRTypeMismatch, "type " & baseType.Describe() & " is not indexable with at", "at supports Vec, Arr, Str, Bytes, Map, Tuple, Ref and SIMD vectors")
            Return AxType.BottomType
        End Function

        Private Function ContainsExternalRecordBufferWrite(e As ExprNode) As Boolean
            If e Is Nothing Then Return False
            Dim callNode = TryCast(e, CallExprNode)
            If callNode IsNot Nothing Then
                Dim fn = TryCast(callNode.Callee, NameExprNode)
                If fn IsNot Nothing AndAlso fn.Kind = IdentifierKind.FieldAccessor AndAlso callNode.Arguments.Count = 1 Then
                    Dim rt As AxType = Nothing
                    If _exprTypes.TryGetValue(callNode.Arguments(0), rt) AndAlso rt.IsRecord AndAlso _externalRecordNames.Contains(rt.RecordName) Then
                        Dim fi = rt.FieldIndex(fn.Text.Substring(1))
                        If fi >= 0 Then
                            Dim ft = rt.TupleElements(fi)
                            If ft.IsVec OrElse ft.IsArray OrElse ft.IsMap OrElse ft.IsSet OrElse ft.IsRef Then Return True
                        End If
                    End If
                End If
            End If
            Dim found As Boolean = False
            AstTraversal.ForEachChildExpr(e, Sub(child)
                                                   If Not found AndAlso ContainsExternalRecordBufferWrite(child) Then found = True
                                               End Sub)
            Return found
        End Function

        Private Function InferSet(expr As SetExprNode, scope As InferScope) As AxType
            Dim place = TryCast(expr.Target, AtPlaceNode)
            If place Is Nothing OrElse place.Arguments.Count < 1 Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "set! requires a place of the form (at ...)", "example: (set! (at v i) value)")
            End If
            Dim containerType = InferExpr(place.Arguments(0), scope)
            If _externalRecordNames.Count > 0 AndAlso ContainsExternalRecordBufferWrite(place.Arguments(0)) Then
                If _warnedExternalMutationSpans.Add(expr.Span) Then
                    _bag.AddWarning(DiagnosticCodes.ExternalRecordMutationWarning, expr.Span,
                                    "set! writes into a buffer exposed by a field of a referenced library record",
                                    "use the library's *! mutation API (for example tensor_f64_set! / tensor_f64_acc!), or copy into a locally owned container")
                End If
            End If
            If containerType.IsRef Then
                If place.Arguments.Count <> 1 Then
                    Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "Ref place must be (at r) with no index", Nothing)
                End If
                InferExprExpected(expr.Value, containerType.ElementType, scope, "Ref assignment")
                Return AxType.UnitType
            End If
            If place.Arguments.Count < 2 Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "set! requires an index for " & containerType.Describe(), Nothing)
            End If
            Dim finalContainer = containerType
            For k As Integer = 1 To place.Arguments.Count - 2
                finalContainer = InferIndexStep(finalContainer, place.Arguments(k), expr.Span, scope)
            Next
            Dim indexExpr = place.Arguments(place.Arguments.Count - 1)
            If finalContainer.IsArray OrElse finalContainer.IsVec Then
                Dim idxType = InferExpr(indexExpr, scope)
                RequireArrayIndex(idxType, indexExpr.Span, "set! index")
                InferExprExpected(expr.Value, finalContainer.ElementType, scope, "element assignment")
                Return AxType.UnitType
            End If
            If finalContainer.IsMap Then
                InferExprExpected(indexExpr, finalContainer.ElementType, scope, "set! map key")
                InferExprExpected(expr.Value, finalContainer.ValueType, scope, "set! map value")
                Return AxType.UnitType
            End If
            If containerType.IsStr OrElse containerType.IsList OrElse containerType.IsTuple OrElse containerType.IsRecord OrElse containerType.IsSet OrElse containerType.IsOpt OrElse containerType.IsRes Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch, "type " & containerType.Describe() & " is immutable or not assignable with set!", Nothing)
            End If
            Fail(place.Arguments(0).Span, DiagnosticCodes.IRUnsupported, "set! does not support " & containerType.Describe(), Nothing)
            Return AxType.UnitType
        End Function

        Private Sub RequireArrayIndex(t As AxType, span As SourceSpan, what As String)
            If Not t.IsInteger OrElse t.IRType.BitWidth <> 64 Then
                Fail(span, DiagnosticCodes.IRTypeMismatch, what & " must be an Int (64-bit) value, found " & t.Describe(), "use an Int index expression")
            End If
        End Sub

        Private Sub CollectFnCallHints(fnName As String, fnNode As FnExprNode, exprs As IEnumerable(Of ExprNode), scope As InferScope, hints As Dictionary(Of String, AxType))
            For Each e In exprs
                ScanCallsForFn(fnName, fnNode, e, scope, hints)
            Next
        End Sub

        Private Sub ScanCallsForFn(fnName As String, fnNode As FnExprNode, expr As ExprNode, scope As InferScope, hints As Dictionary(Of String, AxType))
            If expr Is Nothing Then Return
            Dim callExpr = TryCast(expr, CallExprNode)
            If callExpr IsNot Nothing Then
                Dim calleeNm = DirectCastName(callExpr.Callee)
                If calleeNm = fnName Then
                    For ai As Integer = 0 To callExpr.Arguments.Count - 1
                        If ai >= fnNode.Parameters.Count Then Exit For
                        Dim pname = fnNode.Parameters(ai).Name
                        If hints.ContainsKey(pname) Then Continue For
                        Dim argExpr = callExpr.Arguments(ai)
                        Dim hint As AxType = Nothing
                        If TypeOf argExpr Is IntegerLiteralExprNode Then
                            hint = AxType.IntegerType(IRType.I64, "Int")
                        ElseIf TypeOf argExpr Is DecimalLiteralExprNode Then
                            hint = AxType.FloatType(IRType.Double)
                        ElseIf TypeOf argExpr Is StringLiteralExprNode Then
                            hint = AxType.StrType
                        ElseIf TypeOf argExpr Is BoolLiteralExprNode Then
                            hint = AxType.BoolType
                        Else
                            Dim an = TryCast(argExpr, NameExprNode)
                            If an IsNot Nothing Then scope.TryLookup(an.Text, hint)
                        End If
                        If hint IsNot Nothing Then hints(pname) = hint
                    Next
                End If
                ScanCallsForFn(fnName, fnNode, callExpr.Callee, scope, hints)
                For Each a In callExpr.Arguments
                    ScanCallsForFn(fnName, fnNode, a, scope, hints)
                Next
                Return
            End If
            Dim children As New List(Of ExprNode)()
            Dim ifN = TryCast(expr, IfExprNode)
            If ifN IsNot Nothing Then children.AddRange({ifN.Condition, ifN.ThenBranch, ifN.ElseBranch})
            Dim whenN = TryCast(expr, WhenExprNode)
            If whenN IsNot Nothing Then children.AddRange(whenN.Body) : children.Add(whenN.Condition)
            Dim letN = TryCast(expr, LetExprNode)
            If letN IsNot Nothing Then
                For Each b In letN.Bindings : children.Add(b.Value) : Next
                children.AddRange(letN.Body)
            End If
            Dim loopN = TryCast(expr, LoopExprNode)
            If loopN IsNot Nothing Then
                For Each b In loopN.Bindings : children.Add(b.Value) : Next
                children.AddRange(loopN.Body)
            End If
            Dim recurN = TryCast(expr, RecurExprNode)
            If recurN IsNot Nothing Then children.AddRange(recurN.Arguments)
            Dim forN = TryCast(expr, ForExprNode)
            If forN IsNot Nothing Then children.Add(forN.Collection) : children.AddRange(forN.Body)
            Dim forCN = TryCast(expr, ForCollectExprNode)
            If forCN IsNot Nothing Then children.Add(forCN.Collection) : children.Add(forCN.Body)
            Dim whileN = TryCast(expr, WhileExprNode)
            If whileN IsNot Nothing Then children.Add(whileN.Condition) : children.AddRange(whileN.Body)
            Dim matchN = TryCast(expr, MatchExprNode)
            If matchN IsNot Nothing Then
                children.Add(matchN.Scrutinee)
                For Each cl In matchN.Clauses : children.AddRange(cl.Body) : Next
            End If
            Dim condN = TryCast(expr, CondExprNode)
            If condN IsNot Nothing Then
                For Each cl In condN.Clauses : children.Add(cl.Condition) : children.Add(cl.Result) : Next
                children.Add(condN.ElseBody)
            End If
            Dim logN = TryCast(expr, LogicalExprNode)
            If logN IsNot Nothing Then children.AddRange(logN.Operands)
            Dim vecN = TryCast(expr, VecLiteralExprNode)
            If vecN IsNot Nothing Then children.AddRange(vecN.Items)
            Dim setN = TryCast(expr, SetLiteralExprNode)
            If setN IsNot Nothing Then children.AddRange(setN.Items)
            Dim mapN = TryCast(expr, MapLiteralExprNode)
            If mapN IsNot Nothing Then
                For Each en In mapN.Entries : children.Add(en.Key) : children.Add(en.Value) : Next
            End If
            Dim atN = TryCast(expr, AtExprNode)
            If atN IsNot Nothing Then children.AddRange(atN.Arguments)
            Dim setExprN = TryCast(expr, SetExprNode)
            If setExprN IsNot Nothing Then
                Dim plN = TryCast(setExprN.Target, AtPlaceNode)
                If plN IsNot Nothing Then children.AddRange(plN.Arguments)
                children.Add(setExprN.Value)
            End If
            For Each ch In children
                ScanCallsForFn(fnName, fnNode, ch, scope, hints)
            Next
        End Sub

        Private Shared Function GetSelectorParamIndex(fn As FnExprNode) As Integer
            If fn Is Nothing OrElse fn.Parameters.Count < 1 OrElse fn.ReturnType IsNot Nothing Then Return -1
            For Each p In fn.Parameters
                If p.TypeAnnotation IsNot Nothing Then Return -1
            Next
            If fn.Body.Count <> 1 Then Return -1
            Dim last = TryCast(fn.Body(0), NameExprNode)
            If last Is Nothing Then Return -1
            For i As Integer = 0 To fn.Parameters.Count - 1
                If String.Equals(last.Text, fn.Parameters(i).Name, StringComparison.Ordinal) Then Return i
            Next
            Return -1
        End Function

        Private Shared Function TryGetIdentityLambda(expr As ExprNode) As FnExprNode
            Return TryCast(expr, FnExprNode)
        End Function

        Private Shared Function FindPolyIdentity(name As String, scope As InferScope) As FnExprNode
            Dim current = scope
            While current IsNot Nothing
                Dim found As FnExprNode = Nothing
                If current.PolyIdentities.TryGetValue(name, found) Then Return found
                current = current.Parent
            End While
            Return Nothing
        End Function

        Private Function InferDo(expr As DoExprNode, scope As InferScope) As AxType
            If expr.Body.Count = 0 Then
                Fail(expr.Span, DiagnosticCodes.MalformedForm, "do requires at least one expression",
                     "example: (do (println x) (+ x 1))")
            End If
            For i As Integer = 0 To expr.Body.Count - 2
                Dim t = InferExpr(expr.Body(i), scope)
                If Not t.IsUnit Then
                    Fail(expr.Body(i).Span, DiagnosticCodes.IRTypeMismatch,
                         "non-final expression in do must have type Unit",
                         "only the last expression of do produces a value; wrap side effects in a Unit-returning call or move the expression last")
                End If
            Next
            Return InferExpr(expr.Body(expr.Body.Count - 1), scope)
        End Function

        Private Function InferBlock(expr As BlockExprNode, scope As InferScope) As AxType
            For Each active In _inferBlockStack
                If String.Equals(active.Label, expr.Label, StringComparison.Ordinal) Then
                    Fail(expr.Span, DiagnosticCodes.DuplicateBinding,
                         "duplicate active block label '" & expr.Label & "'",
                         "nested blocks must use distinct labels; there is no label shadowing")
                End If
            Next
            Dim child As New InferScope(scope)
            Dim ctx As New InferBlockContext With {
                .Label = expr.Label,
                .LoopDepth = _inferLoopStack.Count,
                .FnDepth = _inferFnDepth
            }
            _inferBlockStack.Push(ctx)
            Dim bodyType As AxType
            Try
                bodyType = InferExprList(expr.Body, child)
            Finally
                _inferBlockStack.Pop()
            End Try
            If ctx.HasReturnFrom Then
                Return JoinTypes(bodyType, ctx.ResultType, expr.Span, "block '" & expr.Label & "'")
            End If
            Return bodyType
        End Function

        Private Function InferReturnFrom(expr As ReturnFromExprNode, scope As InferScope) As AxType
            Dim target As InferBlockContext = Nothing
            For Each active In _inferBlockStack
                If String.Equals(active.Label, expr.Label, StringComparison.Ordinal) Then
                    target = active
                    Exit For
                End If
            Next
            If target Is Nothing Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported,
                     "return-from '" & expr.Label & "' has no enclosing block",
                     "wrap it in (block " & expr.Label & " ...) inside the same function")
            End If
            If target.FnDepth <> _inferFnDepth Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported,
                     "return-from '" & expr.Label & "' cannot cross a function boundary",
                     "block and return-from must be inside the same fn/defn")
            End If
            If target.LoopDepth <> _inferLoopStack.Count Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported,
                     "return-from '" & expr.Label & "' cannot cross a loop boundary",
                     "keep return-from inside the same loop nesting level as its block")
            End If
            target.HasReturnFrom = True
            If target.ResultType IsNot Nothing Then
                Dim vt = InferExprExpected(expr.Value, target.ResultType, scope, "return-from '" & expr.Label & "'")
                EnsureAssignable(target.ResultType, vt, expr.Value.Span, "return-from '" & expr.Label & "'")
            Else
                target.ResultType = InferExpr(expr.Value, scope)
            End If
            Return AxType.BottomType
        End Function

        Private Function InferTrap(expr As TrapExprNode, scope As InferScope) As AxType
            If Diagnostics.DiagnosticCatalog.Find(expr.Code) Is Nothing Then
                Fail(expr.Span, DiagnosticCodes.TrapCodeUnregistered,
                     "trap code '" & expr.Code & "' is not registered",
                     "use a registered diagnostic code (see axc explain E2013) or add it to the diagnostic catalog")
            End If
            If expr.MessageArgs.Count = 0 Then
                Fail(expr.Span, DiagnosticCodes.MalformedForm, "trap requires a message expression",
                     "example: (trap E2013 ""shape mismatch"" (tensor_f64_shape x))")
            End If
            Dim msgType = InferExpr(expr.MessageArgs(0), scope)
            EnsureAssignable(AxType.StrType, msgType, expr.MessageArgs(0).Span, "trap message")
            For i As Integer = 1 To expr.MessageArgs.Count - 1
                Dim dt = InferExpr(expr.MessageArgs(i), scope)
                If dt.IsVoid Then
                    Fail(expr.MessageArgs(i).Span, DiagnosticCodes.IRTypeMismatch,
                         "trap detail argument must have a printable value type", Nothing)
                End If
            Next
            Return AxType.BottomType
        End Function

        Private Sub WarnPanic(span As SourceSpan)
            If _warnedPanicSpans.Add(span) Then
                _bag.AddWarning(DiagnosticCodes.PanicDeprecatedWarning, span,
                                "panic is deprecated; use a coded (trap E#### ...) form or return (Res T E)",
                                "use (trap E2017 ""message"" details) for violated preconditions, or return (Res T E) for expected failures")
            End If
        End Sub

        Private Function InferLet(expr As LetExprNode, scope As InferScope) As AxType
            CheckLetChainDepth(expr.Span)
            _letDepth += 1
            Try
                Return InferLetCore(expr, scope)
            Finally
                _letDepth -= 1
            End Try
        End Function

        Private Sub CheckLetChainDepth(span As SourceSpan)
            If _letDepth = DeepLetChainLimit Then
                If Not _warnedDeepLetSpans.Contains(span) Then
                    _warnedDeepLetSpans.Add(span)
                    _bag.AddWarning(DiagnosticCodes.DeepLetChainWarning, span,
                                    "let chain depth exceeds " & DeepLetChainLimit.ToString(CultureInfo.InvariantCulture) & "; flatten it",
                                    "merge sequential bindings into one let with (rebind name value), or use do/block for sequencing")
                End If
            End If
        End Sub

        Private Function InferLetCore(expr As LetExprNode, scope As InferScope) As AxType
            Dim child As New InferScope(scope)
            For Each binding In expr.Bindings
                If binding.IsRebind Then
                    Dim existingType As AxType = Nothing
                    If Not child.Vars.TryGetValue(binding.Name, existingType) Then
                        Fail(binding.Span, DiagnosticCodes.InvalidRebind,
                             "rebind of '" & binding.Name & "' has no earlier binding in this let",
                             "declare (name value) earlier in the same let binding list before using (rebind name value)")
                    End If
                    If binding.TypeAnnotation IsNot Nothing Then
                        Dim annotated = ResolveType(binding.TypeAnnotation, binding.TypeAnnotation.Span, "rebind of '" & binding.Name & "'")
                        EnsureAssignable(existingType, annotated, binding.TypeAnnotation.Span, "rebind of '" & binding.Name & "'")
                    End If
                    Dim vt = InferExprExpected(binding.Value, existingType, child, "rebind of '" & binding.Name & "'")
                    EnsureAssignable(existingType, vt, binding.Value.Span, "rebind of '" & binding.Name & "'")
                    child.Vars(binding.Name) = existingType
                    Continue For
                End If
                If child.Vars.ContainsKey(binding.Name) Then
                    Fail(binding.Span, DiagnosticCodes.DuplicateBinding, "duplicate let binding '" & binding.Name & "'", "binding names must be unique (no shadowing); use (rebind " & binding.Name & " value) to update it")
                Else
                    CheckLocalShadowing(binding.Name, binding.Span, scope, "let binding")
                End If
                If binding.TypeAnnotation Is Nothing Then
                    Dim idFn = TryGetIdentityLambda(binding.Value)
                    If idFn IsNot Nothing Then
                        child.PolyIdentities(binding.Name) = idFn
                        Continue For
                    End If
                End If
                Dim vt2 As AxType
                Dim varType As AxType
                If binding.TypeAnnotation IsNot Nothing Then
                    Dim expected = ResolveType(binding.TypeAnnotation, binding.TypeAnnotation.Span, "let binding '" & binding.Name & "'")
                    vt2 = InferExprExpected(binding.Value, expected, child, "let binding '" & binding.Name & "'")
                    EnsureAssignable(expected, vt2, binding.Value.Span, "let binding '" & binding.Name & "'")
                    varType = expected
                Else
                    Dim bindingFn = TryCast(binding.Value, FnExprNode)
                    If bindingFn IsNot Nothing Then
                        Dim hints As New Dictionary(Of String, AxType)(StringComparer.Ordinal)
                        CollectFnCallHints(binding.Name, bindingFn, expr.Body, child, hints)
                        _fnParamHintStack.Push(hints)
                        Try
                            vt2 = InferExpr(binding.Value, child)
                        Finally
                            _fnParamHintStack.Pop()
                        End Try
                    Else
                        vt2 = InferExpr(binding.Value, child)
                    End If
                    varType = vt2
                End If
                If varType.IsVoid Then
                    Fail(binding.Span, DiagnosticCodes.IRUnsupported, "let binding '" & binding.Name & "' must have a value type", "Unit/unreachable values cannot be bound to variables")
                End If
                child.Vars(binding.Name) = varType
            Next
            Return InferExprList(expr.Body, child)
        End Function

        Private Function InferLoop(expr As LoopExprNode, scope As InferScope) As AxType
            Dim child As New InferScope(scope)
            Dim loopTypes As New List(Of AxType)()
            For Each binding In expr.Bindings
                If binding.IsRebind Then
                    Fail(binding.Span, DiagnosticCodes.InvalidRebind, "rebind binding is only valid inside let", "use (rebind name value) in a let binding list, not in loop")
                End If
                If child.Vars.ContainsKey(binding.Name) Then
                    Fail(binding.Span, DiagnosticCodes.DuplicateBinding, "duplicate loop binding '" & binding.Name & "'", "binding names must be unique (no shadowing)")
                Else
                    CheckLocalShadowing(binding.Name, binding.Span, scope, "loop binding")
                End If
                Dim vt As AxType
                Dim varType As AxType
                If binding.TypeAnnotation IsNot Nothing Then
                    Dim expected = ResolveType(binding.TypeAnnotation, binding.TypeAnnotation.Span, "loop binding '" & binding.Name & "'")
                    vt = InferExprExpected(binding.Value, expected, child, "loop binding '" & binding.Name & "'")
                    EnsureAssignable(expected, vt, binding.Value.Span, "loop binding '" & binding.Name & "'")
                    varType = expected
                Else
                    vt = InferExpr(binding.Value, child)
                    varType = vt
                End If
                If varType.IsVoid Then
                    Fail(binding.Span, DiagnosticCodes.IRUnsupported, "loop binding '" & binding.Name & "' must have a value type", "Unit/unreachable values cannot be bound to variables")
                End If
                child.Vars(binding.Name) = varType
                loopTypes.Add(varType)
            Next
            _inferLoopStack.Push(loopTypes)
            Try
                Return InferExprList(expr.Body, child)
            Finally
                _inferLoopStack.Pop()
            End Try
        End Function

        Private Function InferRecur(expr As RecurExprNode, scope As InferScope) As AxType
            If _inferLoopStack.Count = 0 Then
                Fail(expr.Span, DiagnosticCodes.IRUnsupported, "recur is only valid inside loop", Nothing)
            End If
            Dim types = _inferLoopStack.Peek()
            If expr.Arguments.Count <> types.Count Then
                Fail(expr.Span, DiagnosticCodes.IRTypeMismatch,
                     "recur expects " & types.Count & " argument(s), found " & expr.Arguments.Count,
                     "the argument count must match the enclosing loop bindings")
            End If
            For i As Integer = 0 To expr.Arguments.Count - 1
                Dim at = InferExpr(expr.Arguments(i), scope)
                EnsureAssignable(types(i), at, expr.Arguments(i).Span, "recur argument " & (i + 1).ToString())
            Next
            Return AxType.BottomType
        End Function

        Private Function InferFor(expr As ForExprNode, scope As InferScope) As AxType
            Dim elemType = InferIterableElementType(expr.Collection, scope)
            Dim child As New InferScope(scope)
            BindIterationPattern(expr.Pattern, elemType, child)
            InferExprList(expr.Body, child)
            Return AxType.UnitType
        End Function

        Private Function InferForCollect(expr As ForCollectExprNode, scope As InferScope) As AxType
            Dim elemType = InferIterableElementType(expr.Collection, scope)
            Dim child As New InferScope(scope)
            BindIterationPattern(expr.Pattern, elemType, child)
            Dim bodyType = InferExpr(expr.Body, child)
            If bodyType.IsVoid Then
                Fail(expr.Body.Span, DiagnosticCodes.IRTypeMismatch, "for_collect body must produce a value", Nothing)
            End If
            Return AxType.VecOf(bodyType)
        End Function

        Private Function InferIterableElementType(collection As ExprNode, scope As InferScope) As AxType
            Dim ct = InferExpr(collection, scope)
            If ct.IsVec OrElse ct.IsList OrElse ct.IsSet Then Return ct.ElementType
            If ct.IsMap Then Return AxType.TupleOf({ct.ElementType, ct.ValueType})
            If ct.IsStr OrElse ct.IsBytes Then
                Fail(collection.Span, DiagnosticCodes.IRTypeMismatch, ct.Describe() & " is not iterated directly",
                     "use (for (x (chars s)) ...) for character iteration")
            End If
            Fail(collection.Span, DiagnosticCodes.IRTypeMismatch, "for/for_collect cannot iterate over " & ct.Describe(),
                 "iterable collections are Vec, List, Set, Map and (range ...)")
            Return AxType.BottomType
        End Function

        Private Sub BindIterationPattern(pattern As PatternNode, elemType As AxType, scope As InferScope)
            Dim vp = TryCast(pattern, VariablePatternNode)
            If vp IsNot Nothing Then
                If scope.Vars.ContainsKey(vp.Name) Then
                    Fail(vp.Span, DiagnosticCodes.DuplicateBinding, "duplicate pattern binder '" & vp.Name & "'", "pattern binder names must be unique")
                Else
                    CheckLocalShadowing(vp.Name, vp.Span, scope.Parent, "for binding")
                End If
                scope.Vars(vp.Name) = elemType
                Return
            End If
            If TypeOf pattern Is WildcardPatternNode Then Return
            Dim tup = TryCast(pattern, TuplePatternNode)
            If tup IsNot Nothing Then
                If Not elemType.IsTuple OrElse elemType.TupleElements.Count <> tup.Elements.Count Then
                    Fail(pattern.Span, DiagnosticCodes.IRTypeMismatch, "tuple pattern does not match iterable element type " & elemType.Describe(), Nothing)
                End If
                For i As Integer = 0 To tup.Elements.Count - 1
                    BindIterationPattern(tup.Elements(i), elemType.TupleElements(i), scope)
                Next
                Return
            End If
            Dim asPat = TryCast(pattern, AsPatternNode)
            If asPat IsNot Nothing Then
                If scope.Vars.ContainsKey(asPat.Name) Then
                    Fail(asPat.Span, DiagnosticCodes.DuplicateBinding, "duplicate pattern binder '" & asPat.Name & "'", "pattern binder names must be unique")
                Else
                    CheckLocalShadowing(asPat.Name, asPat.Span, scope.Parent, "for binding")
                End If
                scope.Vars(asPat.Name) = elemType
                BindIterationPattern(asPat.Pattern, elemType, scope)
                Return
            End If
            Fail(pattern.Span, DiagnosticCodes.IRUnsupported, "for binder must be an irrefutable variable, _, (as x p) or tuple pattern", Nothing)
        End Sub

        Private Sub InferRangeCollection(collection As ExprNode, scope As InferScope)
            Dim callExpr = TryCast(collection, CallExprNode)
            If callExpr Is Nothing OrElse DirectCastName(callExpr.Callee) <> "range" Then
                Fail(collection.Span, DiagnosticCodes.IRUnsupported, "for/for_collect currently support only (range ...) collections in the LLVM backend", "use (range n), (range a b), or (range a b step)")
            End If
            If callExpr.Arguments.Count < 1 OrElse callExpr.Arguments.Count > 3 Then
                Fail(callExpr.Span, DiagnosticCodes.IRTypeMismatch, "range expects 1 to 3 arguments", Nothing)
            End If
            For Each arg In callExpr.Arguments
                Dim at = InferExpr(arg, scope)
                If Not at.IsInteger OrElse at.IRType.BitWidth <> 64 Then
                    Fail(arg.Span, DiagnosticCodes.IRTypeMismatch, "range arguments must be 64-bit Int values in the LLVM backend, found " & at.Describe(), Nothing)
                End If
            Next
            If callExpr.Arguments.Count = 3 Then
                Dim stepLit = TryCast(callExpr.Arguments(2), IntegerLiteralExprNode)
                If stepLit Is Nothing Then
                    Fail(callExpr.Arguments(2).Span, DiagnosticCodes.IRUnsupported, "range step must be a compile-time integer literal in the LLVM backend", "use a literal such as 1 or -1 for the step")
                End If
                If stepLit.Value = BigInteger.Zero Then
                    Fail(callExpr.Arguments(2).Span, DiagnosticCodes.IRTypeMismatch, "range step must not be zero", "use a non-zero literal for the step")
                End If
            End If
        End Sub

        Private Function JoinTypes(a As AxType, b As AxType, span As SourceSpan, context As String) As AxType
            If a.IsBottom AndAlso b.IsBottom Then Return AxType.BottomType
            If a.IsBottom Then Return b
            If b.IsBottom Then Return a
            If a.SameAs(b) Then Return a
            Fail(span, DiagnosticCodes.IRTypeMismatch,
                 "type mismatch in " & context & ": " & a.Describe() & " vs " & b.Describe(),
                 "both branches must have the same type")
            Return AxType.BottomType
        End Function

        Private Sub EnsureAssignable(expected As AxType, actual As AxType, span As SourceSpan, context As String)
            If actual.IsBottom Then Return
            If expected.SameAs(actual) Then Return
            Fail(span, DiagnosticCodes.IRTypeMismatch,
                 "type mismatch in " & context & ": expected " & expected.Describe() & ", found " & actual.Describe(),
                 "AXIOM does not perform implicit numeric conversions; use toF64/toInt or matching literals")
        End Sub

        Private Sub Fail(span As SourceSpan, code As String, message As String, Optional hint As String = Nothing)
            Throw New AxiomCompileException(code, span, message, hint, _currentFileName)
        End Sub

    End Class

End Namespace
