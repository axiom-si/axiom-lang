Namespace CodeGen.Models

    ''' <summary>Internal AXIOM type kinds supported by the LLVM backend.</summary>
    Friend Enum AxKind
        Unit
        Bottom
        IntValue
        RatValue
        Bool
        Float
        Str
        ArrayValue
        ' Fixed-width SIMD vector mapped to LLVM <c>&lt;N x T&gt;</c> (lane type may be Bool for masks). 
        VectorValue
        ' Unicode scalar value (32-bit code point). 
        CharValue
        ' Ordering result Lt=0 / Eq=1 / Gt=2 (32-bit tag). 
        Ordering
        ' Dynamic mutable vector (runtime AxVec*), used by the standard library (Vec T). 
        VecValue
        ' Boxed optional value (runtime AxOpt*; None is a null pointer). 
        OptValue
        ' Boxed result value Ok/Err (runtime AxRes*). 
        ResValue
        ' Immutable singly linked list (runtime AxCons*; Nil is a null pointer). 
        ListValue
        ' Ordered mutable set (runtime AxSet*). 
        SetValue
        ' Ordered mutable map (runtime AxMap*). 
        MapValue
        ' Mutable single-cell reference (runtime AxRef*). 
        RefValue
        ' Heap allocated tuple (runtime AxTuple*). 
        TupleValue
        ' Heap allocated named record (runtime AxTuple* layout, nominal identity). 
        RecordValue
        DataValue
        ' First-class function / closure pointer (uniform word ABI). 
        FunctionValue
        ' Opaque standard-library handle (Dsu, Heap, Deque, SegTree, Fenwick, Graph, Rng). 
        HandleValue
        ' Immutable byte string handle. 
        BytesValue
    End Enum
End Namespace