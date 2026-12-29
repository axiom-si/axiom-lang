Namespace CodeGen.Models

    ''' <summary>Output kind produced by the AXIOM LLVM backend.</summary>
    Public Enum AxiomModuleKind
        Executable = 0
        ''' <summary>Build a native library (DLL + static .lib) exposing top-level defn functions as C ABI APIs.</summary>
        Library = 1
        ''' <summary>Build a static AXIOM library (.lib) whose exported defn functions are linked into other AXIOM projects (no VB interop).</summary>
        StaticLibrary = 2
    End Enum

    ''' <summary>ABI-level marshaling type used by generated VB.NET interop modules.</summary>
    Public Enum AxiomApiType
        Int64
        Int32
        Int16
        Int8
        Float64
        Float32
        [Boolean]
        Utf8String
        F64Array
        ''' <summary>Opaque native pointer for heap values (Tuple/Vec/Opt/Str handles/non-scalar records).</summary>
        OpaquePointer
        ''' <summary>Record passed by value as a generated C struct (C-repr scalar field records only).</summary>
        Record
        Void
    End Enum
End Namespace