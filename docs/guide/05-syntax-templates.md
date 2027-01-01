## 5. Syntax Templates (copy as-is)
### 5.1 Definitions
```lisp
; Function: parameters must be annotated, -> is mandatory; zero parameters allowed
(defn name (p1 T1) (p2 T2) -> R body...)
(use io [println])
(defn main -> Unit (println "hi"))
; Top-level constant (immutable)
(def limit Int 1000000)
; Named record (preferred structured data type; type parameter list must be ())
(record Point ()
  (x F64)
  (y F64))
(record Line ()
  (a Point)
  (b Point)
  (label Str))
; Construction is positional in field order, or by name (order-free, all fields required); field access is (.field r)
(let ((p (Point :y 2.0 :x 1.0)))
  (+ (.x p) (.y p)))
; Algebraic data type: the type variable list is mandatory (write () for no parameters)
; NOTE: multi-constructor data is specified but not yet lowered by the LLVM backend; use record.
(data Expr ()
  (Num (val Int))
  (Add (lhs Expr) (rhs Expr))
  (Neg Expr))
; Generic ADT
(data Option (t)
  (Some t)
  None)
; Imports: canonical square-bracket form only; (use module *) imports everything
(use coll [vec push! len tuple])
(use algo *)
; Qualified reference is available once the module is used
(use str [join])
(str::join "," ["a" "b"])
```
**Naming convention**: values/functions in lowercase (`solve`, `push!`), types/constructors in uppercase (`Expr`, `Some`).
**Import rules**: prelude is automatic; everything else requires `use`. Importing the same name from two different modules, or colliding with a prelude/top-level name, is a compile error. The old flat `(use m a b)` form is not accepted.
### 5.2 Expressions
```lisp
(if c a b)                                ; ternary; both branches must have the same type and both are required
(when c e1 e2)                            ; conditional execution, returns Unit
(cond (c1 e1) (c2 e2) (else e))           ; else is mandatory
(and e...) (or e...)                      ; short-circuit, returns Bool; (and)=true, (or)=false
(not e)                                   ; ordinary function
(do e1 e2 eLast)                      ; sequential; all but last must be Unit; returns last
(block label body...)                 ; scoped early-exit target with result value
(return_from label e)                 ; early exit from enclosing block (no crossing loop/fn)
(trap E2017 "message" detail...)      ; coded failure; E1008 if code not registered
```
### 5.3 Bindings and Function Literals
```lisp
; let is a【sequential】binding, and immutable; initializers see only earlier bindings
(let ((x 1) (y (* x 2)) (z Int 3) (rebind x (+ x 10)))
  (+ x y z))
; Anonymous functions: parameters may be inferred, or annotated
(fn (x) (* x x))
(fn ((x Int) (y Int)) -> Int (+ x y))
```
**Binding / shadowing rules** (violations are compile errors):
- All names bound in overlapping scopes must be distinct: no duplicate binders in one `let`/`loop` list, no duplicate parameters, no duplicate binders in one pattern, and no shadowing of an enclosing local binding.
- Local bindings may not shadow top-level `def`/`defn`, imported names, or prelude names. Different `match` clauses / different functions / different `for` iterations may reuse names.
- `(rebind name expr)` replaces an earlier binding **within the same `let`**, with the same type (`T2006` otherwise); it is the only explicit way to reuse a name.
- `_` binds nothing and may repeat.
- Top-level `def`/`defn` names must be unique and must not collide with prelude or imported names. A top-level name equal to a non-imported module function is allowed (reach it as `module::name`).
- `loop` initial bindings are evaluated sequentially in the enclosing scope; `recur` arguments are evaluated in the current scope and rebind all loop variables simultaneously.
### 5.4 Loops
```lisp
; Iteration, returns Unit; the binder is an【irrefutable】pattern and may destructure
(for (i (range 0 n)) (println i))
(for ((k v) m) (println k v))             ; ordered Map iteration (ascending key)
(for ((v w) (at adj u)) ...)              ; tuple destructuring
; Iterate and collect into a Vec
(for_collect (x xs) (* x x))
(for_collect (_ (range 0 n)) (vec m 0))   ; the key idiom for producing n independent objects!
; while: condition evaluated before each iteration; loop state must be a Ref, read with (at r)
(let ((a (vec n 0)) (i (ref 0)))          ; requires (use coll [vec])
  (while (< (at i) n)
    (set! (at a (at i)) 0)
    (set! (at i) (+ (at i) 1))))
; loop/recur: guarantees tail-call optimization, no stack overflow
(loop ((i 0) (acc 0))
  (if (= i n) acc (recur (+ i 1) (+ acc i))))
```
**`recur` tail-position rule**: inside `loop`, the last expression of the body is tail position. If an expression is in tail position, so are: both branches of `if`; the result expression of each `cond` clause; the last expression of each `match` clause; the last expression of a `let` body. **Nothing else is a tail position**: no initializers, `fn` bodies, `for`/`for_collect`/`while`/`when` bodies, `and`/`or` operands, or call arguments. `recur` is legal only in a tail position of its directly enclosing `loop`, and its argument count and types must match the loop bindings in order.
**Iteration domains**: `for`/`for_collect` accept `Vec`/`Arr` (index order), `List` (head to tail), `Set` (ascending `cmp`), and `Map` (elements are `(k v)` tuples in ascending key order). `Str`/`Bytes` are not iterated directly (use `chars`/`bytes`).
### 5.5 Pattern Matching
```lisp
(match x
  ((Some n) n)                              ; constructor pattern
  ((guard (Some n) (> n 0)) n)              ; guarded pattern (`guard`, not `when`); does NOT count toward coverage
  ((Add a b) (+ (eval a) (eval b)))         ; nested constructor
  ((Point x y) (+ x y))                     ; record pattern (declaration order fields)
  ((a b) a)                                 ; tuple pattern: first element not uppercase
  (0 "zero")                                ; literal pattern (refutable)
  (_ "other"))                              ; wildcard
; as binding
(match xs
  ((as l (Cons _ _)) (len l))
  (Nil 0))
```
**Coverage rule**: the snippet above is a syntax showcase (patterns from different scrutinee types); in real code every clause must match the same scrutinee type and the `match` must be exhaustive. Constructor patterns cover a data type by covering every constructor (recursively in arguments); tuple patterns cover component-wise; `(as x p)` covers exactly what `p` covers; `_` and variable patterns cover everything; `true`/`false` together cover `Bool`; `()` covers `Unit`; other literal patterns (`Int`, `Str`, `Char`, `F64`, fixed-width) are refutable and never contribute coverage, so a fallback is required. `guard` clauses **never count toward coverage** and a fallback is required.
### 5.6 Mutable Places
```lisp
; The only write operation: set! + (at ...); returns Unit
(set! (at v i) 42)     ; Vec / Arr
(set! (at m k) 42)     ; Map: missing key INSERTS; existing key updates
(set! (at r) 42)       ; Ref
(set! (at dp i j) 5)   ; chained indexing: (at dp i j) ≡ (at (at dp i) j)
; Reading a Ref is (at r), not r itself
(let ((r (ref 0))) (set! (at r) 5) (at r))   ; -> 5
```
`let` bindings are **immutable**; `(set! x 5)` is a compile error. `Str`, `Bytes`, `List`, `Tuple`, and `record` values are immutable: writing them is a compile error. Writes into a mutable buffer reached through a referenced library record field (e.g. `(set! (at (.values t) i) v)`) emit `W2006`; use `tensor_f64_set!`/`tensor_f64_acc!` instead. `Vec`/`Arr` out-of-bounds traps; `Map` missing key inserts. When you need mutable local state, use `(ref v)`. `(vec n x)` / `(arr n x)` repeat references to the same `x`; build independent rows with `for_collect` or `mat`.
### 5.7 Canonical Output
`str`, `print`, `println`, `eprint`, `eprintln`, `fmt`'s `{}` placeholders, and `trap` detail arguments all use one canonical form:
| Type | Output |
|---|---|
| `Unit` / `Bool` | `()` / `true` / `false` |
| `Int`, fixed-width | Decimal (leading `-` if negative) |
| `Rat` | `p/q` reduced, q>0; just `p` when q=1 |
| `F64` | Shortest round-trip decimal; finite integral values include `.0`; `nan`, `inf`, `-inf`, `-0.0` |
| `Char` / `Str` | Character as UTF-8 / raw string without quotes or escaping |
| `Tuple` | `(e1 e2 ...)` |
| `Vec` / `Arr` | `[e1 e2 ...]` |
| `List` | `(list e1 e2 ...)` |
| `Map` | `{k1 v1 ...}` keys ascending by `cmp` |
| `Set` | `#{e1 ...}` ascending by `cmp` |
| `Opt` / `Res` | `(Some x)` / `None`; `(Ok x)` / `(Err e)` |
| `Ordering` / user `data` | `Lt` / `Eq` / `Gt`; `(Ctor f1 f2 ...)` fields in declaration order |
| `record` | `(RecordName f1 f2 ...)` fields in declaration order |
| opaque handle | `#<Dsu>`, `#<Heap>`, `#<Deque>`, `#<SegTree>`, `#<Fenwick>`, `#<Graph>`, `#<Rng>` |
Function values are not printable (`str`/`print` on a function is a compile error).

### 5.8 Custom Annotations (`[@name ...]`)
Custom annotations are **not comments**: they are structured symbol metadata, stored in the AST, exported by `axc --annotations`, and optionally acted upon by the compiler. Stack multiple annotations immediately before the target symbol; inside parameter/binding/field lists they may also appear before the name.

```lisp
[@test "addition identity"]
[@tag "algebra" "fast"]
(defn add_id_test -> Bool (= (+ 1 2) 3) true)

[@conditional "DEBUG"]
(defn debug_check (flag Bool) -> Unit (when (not flag) (trap E2017 "failed")))

; Caller-info annotations on trailing parameters (Compiler fills omitted arguments at each call site)
(defn audit_test
  (flag Bool) ([@caller_arg "flag"] expr Str) ([@caller_file] sourceFile Str)
  ([@caller_line] line Int) ([@caller_member] member Str) -> Bool
  flag)
(audit_test (= 1 1))  ; expr="(= 1 1)", sourceFile=..., line=..., member="<top-level>"
```

| Annotation | Meaning |
|---|---|
| `[@conditional "SYM"]` | `defn` must return `Unit`; when `SYM` is not defined via `axc --define SYM`, all direct calls (and their argument evaluation) are removed. Default compilation defines no symbols (Release semantics). |
| `[@caller_arg "p"]` | Injects the source text of the argument for parameter `p` into a trailing `Str` parameter; fallback `"<unknown>"`. |
| `[@caller_file]` | Injects call-site file path into a trailing `Str` parameter; fallback `"<unknown>"`. |
| `[@caller_line]` | Injects call-site 1-based line into a trailing `Int` parameter; fallback `-1`. |
| `[@caller_member]` | Injects enclosing `defn` name into a trailing `Str` parameter; fallback `"<unknown>"`. |
| `[@invariant "expr"]` | `Bool` claim over parameters (or `result` at defn level); `axc verify` instruments `(when (not expr) (trap E2014 ...))`. |
| `[@shape "x [n d]" ...]` | Shape contract on tensor parameters; verified at runtime (`E2013` on mismatch). |
| `[@pure]` | Asserts the function is free of effects (`set!`, `!` calls, IO, trap); checked by `axc verify`. |
| `[@gradcheck "loss" tol]` / `[@property "expr"]` | Verified claim annotations (syntax/target checked; harnesses pending). |

Run `axc verify <file.axm|file.axproj> [--report verify.json]` to validate verification annotations, instrument `[@invariant]`/`[@shape]` checks, check `[@pure]`, run `[@test]` suites and emit a SHA-256-bound verdict.

Caller-info annotations must be on trailing parameters and match the parameter types; violations are `P0110`. An annotation with no target symbol or in expression position is `P0109`. See `bcl/skill/debug-audit.md` for the DebugAudit annotation conventions (`[@test]`, `[@audit_setup]`, etc.).
