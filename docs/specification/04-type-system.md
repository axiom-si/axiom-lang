## 4. Type System
### 4.1 Built-in Types
| Type | Semantics |
|---|---|
| `Unit` | Unit type, sole value `()` |
| `Bool` | `true` / `false` |
| `Int` | **Arbitrary-precision integer**, never overflows |
| `I8 I16 I32 I64` | Fixed-width two's-complement signed integers; arithmetic **checks for overflow** by default; overflow traps |
| `U8 U16 U32 U64` | Fixed-width unsigned integers; same as above |
| `F32 F64` | IEEE 754 binary32 / binary64; no implicit conversions |
| `Rat` | **Exact rational number**, reduced to gcd=1 with denominator > 0 |
| `Char` | Unicode scalar value |
| `Str` | Immutable Unicode string (semantics based on code point sequences) |
| `Bytes` | Immutable byte string |
| `Arr T` | Fixed-length mutable array (length is a runtime value) |
| `Vec T` | Variable-length array |
| `List T` | Immutable singly linked list (structural sharing); constructors `Nil` / `(Cons x xs)` |
| `Set T` | Ordered mutable set, iterated in ascending key order |
| `Map K V` | Ordered mutable map, iterated in ascending key order |
| `Ref T` | Single-element mutable cell; read with `(at r)`, write with `(set! (at r) v)` |
| `Opt T` | `Some T` \| `None` |
| `Res T E` | `Ok T` \| `Err E` |
| `Ordering` | `Lt` \| `Eq` \| `Gt`; returned by `cmp` / `total_cmp` |
| `(Tuple A B ...)` | Tuple (length >= 2); immutable positional fields |
| `Point` (a `record` name) | Nominal record type declared by `(record Point () (x F64) (y F64))`; immutable named fields, `.x` accessor |
| `(-> A B R)` | Fixed-arity function type, **last one is the return type**; `(-> R)` denotes a zero-argument function |
| Opaque stdlib handles | `Dsu`, `(Heap T)`, `(Deque T)`, `(SegTree T)`, `(Fenwick T)`, `Graph`, `Rng`; mutable handles created only by the constructors in Section 7; non-comparable with `=`/`cmp` (compile error); canonical print is a fixed tag such as `#<Heap>` |
### 4.2 Records (`record`) and Algebraic Data Types
Records are the preferred way to model structured data (the BCL uses them for DOM nodes, DataFrame, tensors, models and results). They are nominal, immutable named-field product types:

```lisp
(record Point ()
  (x F64)
  (y F64))

(record Line ()
  (a Point)
  (b Point)
  (label Str))

(let ((p (Point 1.0 2.0)))
  (+ (.x p) (.y p)))
```
- Syntax: `(record Name (typeParams...) (field Type) ...)`. The type parameter list is mandatory; the current LLVM backend supports only `()` (non-empty type parameters are rejected as `G0001`). Every field must be named, and a record must declare at least one field.
- Construction: `(Name expr ...)` passes fields positionally in declaration order, or `(Name :field expr ...)` passes all fields by name in any order (arity, duplicate/unknown/missing fields and field types are checked at compile time; mixing positional and named arguments is `P0104`).
- Field access: `(.field r)` returns the field type and is valid only when `r` has a record type declaring that field. `at`/`get` are not defined on records; use `.field` or pattern destructuring. Records are immutable: `set!` into a record is a compile error (use `Ref T`/`Vec`/`Map` for mutable state). Writing through a mutable container reached from a **referenced library record field** (e.g. `(set! (at (.values t) i) v)`) emits `W2006`; use the library mutation API instead (`tensor_f64_set!`/`tensor_f64_acc!`).
- Pattern matching: `(match r ((Point x y) ...))` destructures fields in declaration order. A record has a single constructor, so a record pattern is refutable only if one of its subpatterns is refutable.
- Identity and derived operations: records are **nominal** (two records with identical fields are distinct types). `=` and `cmp` are derived structurally field by field in declaration order; fields containing functions or opaque handles are not comparable (compile error). Canonical printing is `(Point 1.0 2.0)`.
- Recursive field composition is rejected: a record's field types must not form a direct or indirect cycle (break recursion with `Vec`/index handles as in DOM node tables).
- Records are values (not generalized polymorphic); `(Vec Point)`, `(Map Str Point)`, `(Opt Point)` and constructor applications are regular values.
- Interop: records with only scalar fields (`Int`/fixed-int/float/`Bool`/`Char`/`Ordering`) cross the exported C ABI by value as generated `AxmRec_<Name>` structs; records containing any other field type cross as opaque `void*`.
- Multi-constructor algebraic data types (`data`, e.g. expression trees) are lowered in the LLVM backend (structural `=`/`cmp` and constructor patterns); generic/recursive record fields remain restricted.
- Tuples with three or more components are a positional trap: literal `(at t k)` indexing emits `W2001` — prefer a `record` with named fields.

**Planned/legacy ADT syntax (described in the spec, not yet lowered):**
```lisp
; The type variable list is mandatory (it may be empty ())
(data Option (t)
  (Some t)
  None)
(data Expr ()
  (Num (val Int))
  (Add (lhs Expr) (rhs Expr))
  (Neg Expr))
```
- Named fields `(name type)` automatically generate accessor functions `.name`, e.g. `(.val e)`, `(.lhs e)`.
- Fields may also be anonymous (just a type written directly), in which case they can only be accessed positionally via pattern matching.
- **All user types automatically derive structural equality `=` and total order `cmp`** (types containing function types or opaque handles are non-comparable, which is a compile-time error).
- User constructors and fields are ordered: constructors in declaration order, fields in declaration order.
### 4.3 Key Points of the Type Rules
1. **`defn` must be fully annotated** (parameters and return type). This is deliberate: the signature is the LLM's "contract," and writing the signature before the implementation significantly reduces the error rate.
2. **`fn` parameters may be inferred** (monomorphic local inference in the HM style), but may be annotated when needed.
3. **`let` bindings are inferred**, but may be explicitly annotated.
4. **Numeric literal overloading**: integer literals ∈ `{Int, I64, F64, Rat}`, decimal literals ∈ `{F64, Rat}`; after solving, unconstrained literals are typed according to the default rules. Fixed-width float literals with suffix `f32`/`f64` are typed `F32`/`F64`. A literal whose value does not fit its fixed-width type is a compile-time error.
5. **Mixed arithmetic permits only exact promotion**: `Int` may be promoted to `Rat` (lossless); `Int → F64` and `Rat → F64` are **not allowed**. To convert to floating point, you must use `toF64` explicitly. Fixed-width types do not participate in mixed arithmetic.
6. **Value restriction**: only syntactic (non-expansive) values — `fn`, atomic literals, and immutable constructor applications (`Some`, `Ok`, `Err`, `Nil`, `Cons`, user `data` constructors, `tuple` of values, `list` of values) — are generalized. Mutable literals (`[...]`, `{...}`, `#{...}`) and constructor calls (`vec`, `arr`, `set`, `ref`, `heap`, `deque`, ...) are expansive and are **not** generalized; empty mutable containers must be annotated or inferred from subsequent use.
7. **No shadowing**: value names (prelude, imports, top-level `def`/`defn`, local bindings) live in one namespace; see Section 5.4 for the exact binding and collision rules. To replace a value intentionally, use `(rebind name expr)` inside one `let` (same type required, `T2006` otherwise).
```lisp
(+ 1 (/ 1 2))  ; Rat, Int is exactly promoted to Rat
(+ 1.0 1)      ; Compile error: F64 and Int do not match
(+ 1.0 1.0)    ; F64
```
