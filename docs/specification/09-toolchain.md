## 9. Toolchain (Agent-First)
### 9.1 Structured Diagnostics
`axc --diags=json` outputs:
```json
{
  "ok": false,
  "diags": [{
    "file": "main.axm",
    "line": 3, "col": 9, "end_line": 3, "end_col": 11,
    "code": "E1002",
    "severity": "error",
    "msg": "type mismatch: expected `F64`, found `Int`",
    "hint": "integer literals default to `Int`; write `1.0` to get `F64`"
  }]
}
```
Companion commands:
- `axc explain E1002`: prints the full explanation of that error code along with a repair plan (`E2013`..`E2019` are registered v2 trap codes; `W2001`/`W2003`..`W2006` and `T2005`/`T2006` are documented).
- `axc --grammar`: exports the complete grammar as JSON (so an agent can "consult the manual" at any time).
- `axc --fmt`: canonical formatting output (parse → print → parse again; the result must be identical).
- `axc --ir main.axm [--out main.ll]` (alias `--emit-ir`): lowers the AST to LLVM IR objects and emits textual LLVM IR.
- `axc build main.axm [--out program.exe] [--ir-out main.ll]`: generates IR, verifies it with LLVM, and compiles/links a native x86-64 executable through `LLVM-C.dll` + `clang`.
- `axc run main.axm [--out program.exe] [--ir-out main.ll]`: compiles as in `build`, executes the native program, and returns its exit code. Top-level expressions execute in source order; a zero-argument `defn main` is called automatically, and an `Int` return from `main` becomes the process exit code.
### 9.1b `axc verify` (Self-Verification)
```bash
axc verify <file.axm|file.axproj> [--report verify.json] [--out verify.exe]
```
Pipeline: compile-time annotation validation (`AnnotationVerifier`, `T2005` on malformed claims) → static purity analysis (`[@pure]`) → canonical-format idempotence → source instrumentation of `[@invariant]` (`E2014`) and `[@shape]` (`E2013`) → compile + run `[@test]` DebugAudit suite → SHA-256-bound verdict in `verify.json`:
```json
{"ok": true, "project": "...", "sources_sha256": "...", "fmt_idempotent": true,
 "audit": {"tests": 1, "failed": 0}, "invariants": {"checked": 1},
 "shapes": {"checked": 0}, "gradcheck": {"functions": 0},
 "properties": {"checked": 0}, "pure": {"checked": 0, "violations": 0}}
```
`[@gradcheck "loss_fn" tol]` and `[@property "expr"]` are validated syntactically; finite-difference and generated-property harnesses are not yet emitted.
### 9.2 `--safe` Mode
An optional **trap-elimination** analysis: rejects any expression that could possibly trap (non-constant-index `at`, `div` that could divide by zero, non-exhaustive matches, and the per-function boundary traps in Section 7). Programs that pass `--safe` are **partiality-free**. This provides a nice gradient:
- Default: traps are allowed, but behavior is fully deterministic.
- `--safe`: compile-time proof of no traps (conservative trap-elimination: `S0002`/`S0003`/`S0004`; explicit `trap` is rejected in `--safe` code; use `(Res T E)` for expected failures).
### 9.3 LLVM Backend (Implemented Subset)
The current `Axiom.LLVM` backend (in `Axiom.vbproj`, through `VisualStudio.NET5.vbproj`'s LLVM wrapper) parses AXIOM, infers backend types, lowers the AST to `IRModule`/`IRFunction`/`IRInstruction` objects, renders IR text, verifies it via `LLVM-C.dll`, and links an x64 executable with the LLVM toolchain in `C:\clang+llvm-23.1.7-x86_64-pc-windows-msvc\bin` (override with `LLVM_BIN_DIR`/`LLVM_HOME` or `llvmBinDir`).
Supported today:
- Types: `Int` (arbitrary-precision runtime bignum; `axm_int_*` runtime helpers, boxed word representation, C ABI converts to/from `int64_t`), `I8/I16/I32/I64`, `U8/U16/U32/U64` (same-width integer storage; overflow-checked with distinct signed/unsigned tags), `F32`/`F64`, `Bool`, `Char`, `Str`, `Ordering`, `Unit`, declared records `(record Name () (field Type) ...)`, caller-provided one-dimensional arrays `(Arr T)` (raw `ptr` buffers; `(Arr F64)` is supported in interop APIs as `Double()`), dynamic vectors `(Vec T)`, optionals `(Opt T)`, results `(Res T E)`, lists `(List T)`, ordered sets `(Set T)`, ordered maps `(Map K V)`, references `(Ref T)`, tuples `(Tuple A B ...)`, first-class function values `(-> A B R)`, opaque standard-library handles (`Dsu`, `(Heap T)`, `(Deque T)`, `(SegTree T)`, `(Fenwick T)`, `Graph`, `Rng`), and fixed-width SIMD vectors `(V2 T)` / `(V4 T)` / `(V8 T)` / `(V16 T)` (lowered to LLVM `<N x T>`; see 9.7).
- Forms: top-level `defn`, `def`, `record` (named immutable records with `.field` access and record constructor patterns), `use`, `module` (flattened; `use` is accepted for compatibility but names resolve globally), `let` (including `(rebind name expr)`), `do`, `block`/`return_from`, `trap E####`, `if`, `when`, `cond`, `and`/`or` (short-circuit), `loop`/`recur`, `while`, `fn` expressions/closures, `for`/`for_collect` over `(range ...)`, `Vec`, `List`, `Set` and `Map`, collection literals `[...]` / `{...}` / `#{...}`, `match` over built-in `Opt`/`Res`/`List`/tuple/record/literal/guard patterns, top-level expressions, and zero-argument `main` entry convention.
- Expressions/builtins: prelude numeric/math helpers (`pow gcd lcm floor ceil trunc round exp log sin cos tan sqrt fma nan? total_cmp cmp wrap+/wrap-/wrap* toI8..toU64 toF64 toF32 toInt even? odd?`), Euclidean `div`/`mod`, `min`/`max`/`abs`/`neg`, chained comparisons, SIMD constructors/splat/load/store/vsel/reductions, the standard library `coll` / `math` / `str` / `io` / `test` / `rand` / `algo` functions (see 9.8), array/vector/map/string/tuple/ref indexing `(at ...)` and `set!` (including chained places), string interpolation via `fmt`, canonical printing `str`/`print`/`println`/`eprint`/`eprintln`/`write`, and SIMD lane extraction `(at vector literal-index)`; integer bitwise helpers `bit_and`, `bit_or`, `bit_xor`, `bit_shl`, `bit_shr`, `bit_ushr` are also available; binary byte buffers are supported through `read_binary`/`write_binary` (`(Vec Int)`), `str_to_bytes`, `bytes_slice_str`, `bytes_push_*!` and big-endian `bytes_get_*` codecs.
- Standard-library runtime: an embedded C runtime (`src/Axiom/Runtime/axiom_rt.c`) is compiled with the toolchain `clang.exe` and linked into every executable or library; no external AXIOM runtime library is required.
Implemented numeric and analysis features:
- `Int` is arbitrary precision (self-contained runtime bignum); `Rat` exact rationals, `toRat`, `floor/ceil/trunc/round` on Rat and `Int / Int -> Rat` are implemented, and integer/decimal literals take type `Rat` in an expected `Rat` context (e.g. `(let ((x Rat 1.5)) ...)` or `-> Rat`). Fixed-width integer arithmetic traps on overflow (`E1004`), `div`/`mod` trap on zero (`E1003`), and fixed-width conversions trap on out-of-range (`E1006`). Graph edge weights and some numeric helpers still convert Int to i64 internally (values outside i64 trap `E1006`).
- `(arr n x)` is a heap-allocated raw buffer (length metadata + bounds checks via `axm_arr_check`); generic records (`(record Box (t) ...)`) are instantiated on demand; multi-constructor `data` declarations are lowered; recursive record fields are not supported. Name-shadowing (`T2001`/`T2002`) and match-exhaustiveness (`T2003`) checks are implemented. Empty or element-type-erased containers (`(vec)`, `(heap)`, `(deque)`, `(fenwick n)`, `[]`, `{}`, `#{}`) need a type annotation or other expected-type context unless noted.
- `(Arr T)` created by `(arr n x)` has length metadata and bounds checks; a caller-provided flat buffer has none; dynamic `Vec`/`Map`/`Set`/handles trap on invalid indexes as specified. `--safe` performs a conservative trap-elimination check (unguarded `at`/`div`/`mod`, `trap`/`assert!`, fixed-width arithmetic and unknown calls report `S0002`/`S0003`/`S0004`; guarded `if`/`cond` bounds and non-zero-literal divisors are accepted).
Structural diagnostics (non-fatal warnings): `W2001` literal index into a 3+-tuple, `W2003` defn >80 lines or nesting depth >24, `W2004` `let` chain deeper than 4, `W2005` deprecated `panic`, `W2006` mutation through a referenced library record field buffer.
### 9.4 AXIOM Project Files (`*.axproj`) and VB.NET Interop
An AXIOM library project is a JSON file (`*.axproj`, vbproj-style metadata) placed in the folder containing its `.axm` sources. Build it with:
```bash
axc build MyLib.axproj --diags=json
```
Project schema (all keys except `name`/`outputName` have defaults; keys are case-insensitive; comments/trailing commas allowed; a nested `metadata` object may supply `name`/`version`/`description`/`author`):
```json
{
  "name": "MyLib",
  "version": "1.0.0",
  "description": "Native math library consumed from VB.NET.",
  "author": "...",
  "outputType": "library",            // or "staticLibrary" (AXIOM-only static .lib, no DLL/interop)
  "references": [ "../bcl/src/Csv/Csv.axproj" ],  // optional referenced staticLibrary projects
  "resources": { "cuda/kernels": "kernels/tensor_ops.cu" },  // optional named UTF-8 files
  "outputName": "MyLib",
  "outputDirectory": "bin",
  "rootNamespace": "My.Company.Interop",
  "interopModule": "MyLibInterop",
  "interopFile": "bin/MyLibInterop.vb",
  "generateInterop": true,
  "generateHeader": true,
  "headerFile": "bin/MyLib.h",
  "targetTriple": "x86_64-pc-windows-msvc",
  "llvmBinDir": null,
  "sources": { "include": [ "**/*.axm" ], "exclude": [ "bin/**", "obj/**", "ignored/**" ] },
  "exports": [ "add", "fib" ]
}
```
- **Output type**: `library` (aliases `dll`) emits a native DLL + static `.lib` + VB.NET interop; `staticLibrary` (aliases `static_library`/`static-library`) emits only `.ll`/`.obj`/`.lib` for linkage into other AXIOM projects (`generateInterop` is not allowed and defaults to `false`); `executable` (alias `exe`) emits a native `.exe` linked from the object, runtime object and referenced static libraries (no `.dll`/`.lib`/interop/header), and `axc run MyApp.axproj` builds and runs it. `outputType`, `outputName`, `outputDirectory`, interop settings and metadata are validated (`J0001` invalid JSON, `J0002` invalid metadata, `J0003` no matching sources, `J0004` project I/O failure). Library projects also generate a C/C++ header for their exported C ABI functions by default (`generateHeader` defaults to `true`, `headerFile` defaults to `<outputDirectory>/<outputName>.h`; set `generateHeader` to `false` to disable).
- **Automatic source discovery (vbproj-like globbing)**: all `.axm` files under the project directory are collected recursively; default include is `**/*.axm`; default excludes are `bin/**`, `obj/**` and the configured output directory; custom `sources.include`/`sources.exclude` (or top-level `exclude`/`excludes`) are supported. Relative paths are sorted deterministically before compilation.
- **Exports**: by default every top-level `defn` from all project sources is exported; a non-empty `exports` list restricts exports to those function names (unknown names fail with `G0002`). Internal AXIOM symbols are mangled as `axm_impl_<name>` (used by referencing AXIOM libraries), while each exported function also has a C ABI wrapper symbol `axm_fn_<mangled-name>` with `dllexport`/public linkage for native and VB.NET callers.
- **Library initialization**: in library mode there is no executable `main`; a private `axm_library_init` runs top-level `def`/expressions once (guarded by a module flag) and is invoked at the entry of each exported API function. Avoid concurrent first calls to the library (initialization is not atomically synchronized).
- **Embedded text resources (`resources`)**: an optional object mapping a resource name (slash-separated segments of letters, digits, `_`, `-`, `.`; no `.`/`..` segments) to a project-relative UTF-8 text file inside the project directory. `(resource_text "cuda/kernels")` accepts only a string-literal resource name, requires the resource to be declared by the project being compiled, and returns a normal AXIOM `Str` value. The file bytes are emitted as read-only data in the same COFF object as the project's code, so a static-library consumer that calls the accessor retains the data through normal archive extraction. Resource data is not a filesystem path and is not exported across libraries: a consumer of `Axiom.BCL.Cuda` invokes its functions, not `resource_text` directly. Duplicate names, missing files, non-UTF-8 data and paths escaping the project directory are project diagnostics (`J0002`/`J0004`); unknown names and non-literal calls are compile diagnostics. `axc audit` gathers resources from the audited project and its referenced projects, rejecting conflicting names.
- **AXIOM library references (`references`)**: an array of paths (relative to the `.axproj`) to other `staticLibrary` AXIOM projects. Each referenced project is built automatically when its `.lib` is missing or older than its sources; its exported `defn` signatures become callable in the referencing AXIOM source (external LLVM declarations `axm_impl_<name>`) and its exported `record` type declarations become usable type definitions (transitively); its `.lib` is linked into the referencing DLL/static archive. Referenced projects must use `outputType: "staticLibrary"`; duplicate/cyclic references are errors (no AXIOM source files of the referenced project are merged into the referencing project).
- **Build artifacts** in `<outputDirectory>`:
  - for `library`: `.ll`, `.obj`, `.dll`, `.lib`, `<outputName>.h`, optional `<InteropModule>.vb`;
  - for `staticLibrary`: `.ll`, `.obj`, `.lib`, `<outputName>.h` only (no `.dll`, no interop module).
  - for `executable`: `.ll`, `.obj`, `.exe` only (no `.dll`/`.lib`, no header or interop module);
  - `<outputName>.ll` — LLVM IR text (single module combining all project sources);
  - `<outputName>.obj` — x86-64 COFF object emitted by `LLVM-C.dll`;
  - `<outputName>.dll` — native x86-64 DLL linked with `clang -shared`, exporting the API symbols (used by VB.NET P/Invoke);
  - `<outputName>.lib` — **true static COFF library archive** (`llvm-lib`) containing `<outputName>.obj`; can be statically linked by a native C/C++ program (the DLL import library produced during linking is intentionally replaced by this static archive);
  - `<outputName>.h` - auto-generated C/C++ header declaring every exported symbol (`axm_fn_<name>`) with an include guard, `#include <stdbool.h>`/`<stdint.h>` and `extern "C"` guards for C++.
    C ABI type mapping: `Int`/`I64` -> `int64_t`, `F64` -> `double`, `F32` -> `float`, `Bool` -> `bool`, `Char`/`Ordering` -> `int32_t`, `Str` -> `const char*` (UTF-8), `(Arr F64)` -> `double*`, records with only scalar fields -> by-value `AxmRec_<RecordName>` C structs declared in the header (field order = declaration order; `bool` fields use C `bool`), and other dynamic heap values (`Tuple`/`Vec`/`List`/`Set`/`Map`/`Opt`/`Res`/`Ref`/closures/handles/`Bytes`, records containing non-scalar fields, tensor/DataFrame objects) -> opaque `void*`.
    Static libraries contain the AXIOM runtime object and can be linked directly into C/C++ programs with the generated header.
  - `<InteropModule>.vb` — auto-generated VB.NET P/Invoke module (path from `interopFile`, default `<outputDirectory>/<interopModule>.vb`; disable with `"generateInterop": false`).
- **Generated VB.NET module**: emits `Namespace Global.<rootNamespace>` (when non-empty) and `Public Module <interopModule>` with `Public Const LibraryFile As String = "<outputName>.dll"`. For each exported AXIOM function it emits a private blittable `DllImport(..., EntryPoint:="<symbol>", CallingConvention:=CallingConvention.Cdecl, ExactSpelling:=True)` raw entry plus a public typed wrapper:
  - `Int`/`I64`/`U64` → `Long`; `I32`/`U32` → `Integer`; `I16`/`U16` → `Short`; `I8`/`U8` → `SByte`; `F32` → `Single`; `F64` → `Double`; `Unit` → `Sub`;
  - `Bool` → one-byte `Byte` in the raw ABI and `Boolean` in the public wrapper (`CByte(1)/CByte(0)`, `<> 0`);
  - `Str` → `IntPtr` in the raw ABI and `String` in the public wrapper using `Marshal.StringToCoTaskMemUTF8` / `Marshal.FreeCoTaskMem` for parameters (null-terminated UTF-8; the callee must not retain the pointer) and `Marshal.PtrToStringUTF8` for returned pointers (null → `Nothing`);
  - scalar-only records → generated `Public Structure AxmRec_<Name>` with sequential layout (field order = declaration order, `Bool` fields as `Byte`), passed/returned by value; records with non-scalar fields → `IntPtr` (`void*` opaque pointer).
  Place `<outputName>.dll` next to the .NET assembly or configure a DLL search path. Example generated declaration:
```vbnet
<DllImport("MyLib.dll", EntryPoint:="axm_fn_add", CallingConvention:=CallingConvention.Cdecl, ExactSpelling:=True)>
Private Function __axm_raw_axm_fn_add(a As Long, b As Long) As Long
End Function
Public Function add(a As Long, b As Long) As Long
    Return __axm_raw_axm_fn_add(a, b)
End Function
```
- **CLI JSON result**: `axc build MyLib.axproj --diags=json` returns `{"ok":true,"mode":"library","project":{...},"sources":[...],"outputs":{"ir":"...","object":"...","staticLibrary":"...","dll":"...","interopModule":"...","header":"..."},"exports":[{"name":"add","symbol":"axm_fn_add","returnType":"Int64","parameters":[{"name":"a","type":"Int64"},...]}],"diags":[]}`; the same subset/limitations of Section 9.3 apply to exported native function signatures. Interop array parameters `(Arr F64)` / `(Vec F64)` become `Double()` in the generated VB wrapper (pinned with `GCHandle` for the duration of the native call; raw ABI is `IntPtr`).
### 9.5 Demo: PCA Dimensionality Reduction
- `demo/PcaAxiom/PcaDemo.axproj` + `demo/PcaAxiom/pca.axm`: AXIOM library implementing generic covariance PCA (feature means, covariance matrix, Jacobi eigendecomposition with Newton-based square root, descending eigenvalue order, explained variance ratios, loadings and scores) over caller-provided `(Arr F64)` buffers. Exported API:
  `pca_fit(samples (Arr F64), n Int, d Int, k Int, scores (Arr F64), loadings (Arr F64), means (Arr F64), explained (Arr F64), eigenvalues (Arr F64), workspace (Arr F64)) -> Unit`.
- `demo/VbPcaDemo` (historical; replaced by `demo/VbPcaTensorDemo` / `demo/VbPcaSimdDemo`, see 9.25 and guide 12): VB.NET demo referencing the generated `PcaDemoInterop.vb` and `PcaDemo.dll`; reads `demo/bezdekIris.csv` (150 rows, D1..D4 features), calls `PcaDemoInterop.pca_fit`, prints means, eigenvalues, explained-variance contributions (PC1 ≈ 92.46%, PC2 ≈ 5.31%, cumulative 97.77%), loadings, 2D PCA scores (PC1/PC2), and verifies Iris PCA ratios, orthonormal loadings, and score variance identities.
- Build/run:
  ```bash
  axc build demo/PcaAxiom/PcaDemo.axproj
  # equivalent VB consumers exist at demo/VbPcaTensorDemo and demo/VbPcaSimdDemo
  ```
### 9.6 Demo: MLP (Multi-Layer Perceptron) Training and Inference
- `demo/MlpAxiom/MlpDemo.axproj` + `demo/MlpAxiom/mlp.axm`: AXIOM library implementing a fully connected classifier `d → h (ReLU) → classes (softmax)` with deterministic LCG weight initialization, online SGD with softmax cross-entropy gradient, and probability inference. Softmax `exp` and cross-entropy `log` are implemented in AXIOM (range-reduced Taylor series) so the library needs no external math runtime. Exported APIs:
  - `mlp_init(w1, b1, w2, b2, d, h, classes, seed) -> Unit` (Xavier-like `[-0.7, 0.7)` LCG initialization, zero biases);
  - `mlp_train_epoch(samples, targets, n, d, h, classes, w1, b1, w2, b2, lr, workspace) -> F64` (one online SGD pass, returns mean cross-entropy loss);
  - `mlp_predict_proba(samples, n, d, h, classes, w1, b1, w2, b2, probs, workspace) -> Unit` (softmax probabilities `n × classes`).
  Arrays are caller-allocated flat `(Arr F64)` buffers; `workspace` requires at least `2*h + 2*classes + 2` values (`a1`, logits, probabilities, hidden deltas, max logit, sumExp).
- `demo/VbMlpDemo/VbMlpDemo.vbproj` + `Program.vb`: VB.NET consumer using the generated `MlpDemoInterop.vb` / `MlpDemo.dll`; reads `demo/bezdekIris.csv`, performs a deterministic stratified 80/20 split (120 train / 30 test), shuffles training rows per epoch, trains a `4 → 10 (ReLU) → 3 (softmax)` MLP for 300 epochs (`lr = 0.05`) through `mlp_train_epoch`, runs inference through `mlp_predict_proba`, prints loss progress, train/test accuracy, test confusion matrix and softmax probability examples, and asserts finite decreasing loss, ≥90% train/test accuracy, valid probabilities summing to 1, and the expected split sizes. Reference run: test accuracy 96.67% (29/30), train accuracy 95.00%.
- Build/run:
  ```bash
  axc build demo/MlpAxiom/MlpDemo.axproj
  dotnet build demo/VbMlpDemo/VbMlpDemo.vbproj
  demo/VbMlpDemo/bin/Debug/net10.0/VbMlpDemo.exe
  ```
### 9.7 SIMD Vectors (LLVM Backend Extension)
The LLVM backend implements fixed-width SIMD vectors as LLVM `<N x T>` values so numeric kernels can process 2/4/8/16 lanes per instruction. SIMD is a backend-level extension to the v2 library: it introduces **no new syntax** (vector types are ordinary type applications and SIMD operations are prelude calls), so the lexer, parser and canonical formatter are unchanged.

**Vector types**: `(V2 T)`, `(V4 T)`, `(V8 T)`, `(V16 T)` where lane type `T` is one of `F64`, `F32`, `I64`/`U64`, `I32`/`U32`, `I16`/`U16`, `I8`/`U8`, or `Bool` (comparison masks, LLVM `<N x i1>`). Lane types are explicit: mixing scalar and vector operands or different vector types is a compile error (`G0003`); use a splat builtin to broadcast a scalar.

**Prelude builtins (no `use` required)**:
| Form | Semantics |
|---|---|
| `(v2 a b)` `(v4 a b c d)` `(v8 ...)` `(v16 ...)` | Construct a vector from `N` scalar lane values (all same type) |
| `(v2_splat x)` `(v4_splat x)` `(v8_splat x)` `(v16_splat x)` | Broadcast scalar `x` to all `N` lanes |
| `(v2_load arr i)` `(v4_load arr i)` `(v8_load arr i)` `(v16_load arr i)` | Load `N` consecutive elements from `(Arr T)`/`(Vec T)` starting at element index `i` (element-aligned vector load; no bounds checks) |
| `(v2_store arr i v)` `(v4_store arr i v)` `(v8_store arr i v)` `(v16_store arr i v)` | Store vector `v` into `arr[i .. i+N-1]`; returns `Unit` |
| `+` `-` `*` `/` | Element-wise vector arithmetic with the same rules as scalars (`-` unary allowed; `/` only for F32/F64 lanes) |
| `neg` `abs` `min` `max` | Element-wise unary/min/max |
| `(fma a b c)` | Fused multiply-add `a*b+c` (`llvm.fma`), scalar or vector F32/F64 |
| `(sqrt x)` | IEEE square root (`llvm.sqrt`), scalar or vector F32/F64 |
| `=` `!=` `<` `<=` `>` `>=` | Exactly two vector operands, element-wise comparison returning mask `(VN Bool)`; F32/F64 use IEEE ordered predicates (NaN makes `< <= > >= =` false and `!=` true) |
| `(vsel mask a b)` | Lane-wise selection: `mask` lane true selects `a` lane, otherwise `b` lane |
| `(hsum v)` `(hmax v)` `(hmin v)` | Horizontal reduction to the scalar lane type in lane order `0..N-1` (deterministic left-to-right sequential semantics matching scalar `+`/`min`/`max`) |
| `(at v i)` | Extract lane `i`; `i` must be an integer literal in `[0, N-1]` (compile error otherwise); works on masks too (`Bool`) |
| `(toF64 x)` `(toF32 x)` | Explicit lane-wise numeric conversion for scalars or vectors (`F32→F64`, `F64→F32`, integer→float) |

**Limitations and notes**:
- Vector values are immutable SSA values; `set!` on a vector is a compile error (use `vN_store`).
- `div`/`mod`, `toInt`, printing vector values, chained vector comparisons, and `(Arr (V... T))` are rejected (`G0001`/`G0003`).
- Comparisons return masks; combine masks with nested `vsel` (there are no vector logical operators).
- Exported library APIs cannot expose vector parameters or return values across the C ABI (`G0001`); export `(Arr F64)`/`(Arr F32)` buffers and use `v4_load`/`v4_store` inside the AXIOM function.
- Loads/stores assume valid element ranges; the backend emits no bounds checks (consistent with existing `Arr` semantics).
- The backend emits straight IR without optimization passes; LLVM legalizes each vector width to the target (baseline x86-64 SSE2, so `(V4 F64)` lowers to SSE2 register pairs while still executing one vector operation per IR instruction).
- Example:
```lisp
(use io [println])
(defn dot4 (a (V4 F64)) (b (V4 F64)) -> F64
  (hsum (* a b)))
(println (toInt (dot4 (v4 1.0 2.0 3.0 4.0) (v4 5.0 6.0 7.0 8.0))))  ; 70
; Clamp negative lanes of 4-wide buffers to zero:
(let ((d (v4_load xs 0))
      (m (< d (v4_splat 0.0))))
  (v4_store ys 0 (vsel m (v4_splat 0.0) d)))
```
### 9.8 Standard Library (LLVM Backend Implementation)
The standard library of Section 7 is implemented through a compiled C runtime (`axiom_rt.c`, embedded in `Axiom.vbproj`) plus LLVM lowering in `LlvmIRGenerator.StdLib*.vb` / `LlvmIRGenerator.Closures.vb`. All standard-library names are available unqualified (the backend accepts `use` declarations but resolves names globally). Supported modules/functions:

- **Prelude additions**: `pow` (Int/F32/F64), `gcd`, `lcm`, `floor`, `ceil`, `trunc`, `round` (F64 round is ties-to-even), `exp`, `log`, `sin`, `cos`, `tan`, `sqrt`, `fma`, `nan?`, `total_cmp`, `cmp`, `wrap+`/`wrap-`/`wrap*`, `toI8..toI64`/`toU8..toU64`, `toF64`/`toF32`/`toInt` (with NaN/infinity/range trap for F64→Int), `assert!`, `assert=`, `assert_close!`, `trap` (`panic` deprecated, `W2005`), `str`, `fmt`, constants `pi`, `inf`, `nan`, comparison operators on all comparable types (IEEE for F64, total order for `cmp`), `min`/`max` using total order for floats. `div`/`mod` are Euclidean. Declared operators can be used as values (e.g. `(fold + 0 xs)`, `(sort_by cmp xs)`).
- **`coll`**: `vec` (0 args with context, or `(vec n x)`), `list`, `set`, `tuple`, `ref`, `len`, `get`, `keys`, `values`, `push!`, `pop!`, `insert!`, `erase!`, `clear!`, `sort!`, `reverse!`, `sort`, `sort_by`, `sort_by_key`, `binary_search`, `lower_bound`, `upper_bound`, `map`, `filter`, `fold`, `fold_right`, `count`, `find`, `zip`, `enumerate`, `range`, `slice`, `append`, `concat`, `flat`, `sum`, `prod`, `index_of`, `contains?`, `min_of`, `max_of`, `prefix_sums`, `accumulate`, `unique`, `group_by`. Collection literals `[a b]`, `{k v}`, `#{...}` construct `Vec`, ordered `Map`, ordered `Set`; `for`/`for_collect` iterate `Vec`, `List`, `Set`, `Map` (Map yields 2-tuples) and `(range ...)`.
- **`math`**: `isqrt`, `powmod`, `invmod`, `is_prime`, `factorize` (Map Int Int), `sieve`, `ncr`, `npr`, `catalan`, `fib`, `mat`, `matmul`, `matpow`, `transpose`, `identity` (matrices are `(Vec (Vec T))`; matrix arithmetic supports Int and F64 elements).
- **`str` / `io` / `test` / `rand`**: `str`, `chars`, `split`, `join`, `parse_int`, `parse_f64`, `fmt` (`{}` placeholders, `{{`/`}}` escapes, mismatch traps), `char_at`, `ord`, `chr`, `starts_with?`, `ends_with?`, `find_str`, `trim`, `len`/`slice`/`append` on Str; `read_line`, `read_int`, `read_ints`, `read_all`, `read_file`, `write_file`, `file_exists?`, `print`, `println`, `write`, `eprint`, `eprintln`, `flush!`; `assert!`, `assert=`, `assert_close!`; `rng` (SplitMix64 seeding + xoshiro256**), `next_int`, `next_f64`, `shuffle!`.
- **`algo`**: `dsu`, `dsu_find`, `dsu_union`; `heap`, `heap_push!`, `heap_pop!`, `heap_peek`, `heap_len`, `clear!`; `deque`, `push_front!`, `push_back!`, `pop_front!`, `pop_back!`, `len`, `clear!`; `segtree`, `segtree_set!`, `segtree_fold`; `fenwick`, `bit_add!`, `bit_sum` (Int/F64 elements); `graph`, `add_edge!`, `bfs`, `dfs`, `dijkstra`, `bellman_ford`, `floyd`, `topo_sort`, `scc` (directed weighted graph with Int weights; adjacency-matrix backed).
- **First-class functions**: `fn` expressions/lambdas with capture-by-value closure conversion, indirect calls through function-typed values, top-level functions as values, built-in operators as values; standard-library higher-order functions take and return closures (`map`, `filter`, `fold`, `fold_right`, `sort_by`, `sort_by_key`, `group_by`, `accumulate`, `flat`, `find`, `count`, `segtree`).
- **Built-in ADTs/patterns and records**: `(Opt T)` with `Some`/`None`, `(Res T E)` with `Ok`/`Err`, `(List T)` with `Nil`/`Cons`, `Ordering` with `Lt`/`Eq`/`Gt`, tuples, declared records (construction, `.field`, derived `=`/`cmp`, record constructor patterns), plus `match` for variable/wildcard/literal/tuple/record/constructor/guard/as patterns over these types; `for` supports irrefutable tuple/as patterns for Map/tuple elements.

Not yet implemented (diagnosed as `G0001`/`G0003`): general type-variable unification for constraints that flow from a polymorphic lambda body back into argument typing (e.g. passing `None` where the lambda later requires `(Opt Int)`); concrete call-site monomorphization is implemented. Recursive record fields remain rejected by design. `(arr n x)` returns a heap buffer with length metadata and `axm_arr_check` bounds checks; caller-provided `(Arr T)` buffers remain raw. `--safe` performs the conservative trap-elimination analysis described in 9.2; `match` exhaustiveness and name-shadowing checks report `T2003`/`T2001`/`T2002`/`T2004`; `T2005`/`T2006` cover verification annotations and `rebind`.

### 9.9 AXIOM BCL (AXIOM-Only Static Libraries) — CSV
The `axiom-bcl` repository submodule (`bcl/`) hosts AXIOM-language BCL projects under `bcl/src`. They are compiled with `axc` as `outputType: "staticLibrary"` projects (`.lib` only, no VB.NET interop) and consumed by other AXIOM projects through the `.axproj` `references` field.

- **`bcl/src/Csv/Csv.axproj` (`Axiom.BCL.Csv`)**: AXIOM implementation of CSV table I/O with RFC 4180-style quoting (`"` quoting, `""` escaped quotes, embedded commas/CR/LF), CRLF/LF line ending normalization, optional custom delimiter, and file read/write built on the standard-library `read_file`/`write_file` primitives. Exported AXIOM API: `csv_parse`, `csv_parse_delim`, `csv_escape_field`, `csv_encode`, `csv_encode_delim`, `csv_read_file`, `csv_read_file_delim`, `csv_write_file`, `csv_write_file_delim`, `csv_row_count`, `csv_col_count`, `csv_is_rectangular`, `csv_header`, `csv_data_rows`, `csv_row`, `csv_cell`, `csv_column`, `csv_column_index`.
- Core tables are represented as `(Vec (Vec Str))` (rows of field strings); utilities are provided for header/column/rectangular checks and header-name column lookup.
- **Workflow**:
  1. `axc build bcl/src/Csv/Csv.axproj` → `bcl/src/Csv/bin/Axiom.BCL.Csv.lib` (+ `.ll`, `.obj`);
  2. an AXIOM project (e.g. `test/ProjectSamples/CsvTestAxiom/CsvTest.axproj`) lists `"references": ["../../../bcl/src/Csv/Csv.axproj"]`, calls `csv_read_file`/`csv_cell`/etc. directly, and may export its own C-ABI test APIs (`library` output + `generateInterop`) for VB.NET consumers;
  3. referenced static libraries are auto-rebuilt if missing/stale and linked into the referencing project's DLL/archive; no BCL source files need to be copied.
  4. each static library build also emits a C/C++ header (`bin/<outputName>.h`) for native C/C++ consumers; `scripts/publish-bcl.ps1` rebuilds all `bcl/src/*` projects and publishes headers to `dist/include` and static `.lib` archives to `dist/lib`.

### 9.10 AXIOM BCL — DataFrame
`bcl/src/DataFrame/DataFrame.axproj` (`Axiom.BCL.DataFrame`, `outputType: "staticLibrary"`) provides an R-like DataFrame built entirely in AXIOM on top of the CSV BCL (`references: ["../Csv/Csv.axproj"]`).

- **Representation**: `DataFrame = DataFrame` — ordered column names (field 0) and row-major text data rows (field 1), always rectangular. Manipulation functions return new independent DataFrames (value semantics).
- **API**: construction/CSV IO (`df_new`, `df_from_table`, `df_from_csv`, `df_from_csv_delim`, `df_from_csv_text`, `df_from_csv_text_delim`, `df_to_table`, `df_to_csv`, `df_to_csv_delim`, `df_to_csv_text`, `df_to_csv_text_delim`); metadata/access (`df_nrow`, `df_ncol`, `df_colnames`, `df_rows`, `df_col_index`, `df_has_col`, `df_col`, `df_col_by_name`, `df_row`, `df_cell`, `df_cell_by_name`); typed columns (`df_col_f64`, `df_col_f64_by_name`, `df_col_int`, `df_col_int_by_name`); numeric summaries (`df_col_sum_f64`, `df_col_mean_f64`, `df_col_min_f64`, `df_col_max_f64`); manipulation (`df_select`, `df_drop_col`, `df_rename_col`, `df_mutate_col`, `df_mutate_f64`, `df_filter`, `df_arrange_f64`, `df_arrange_str`, `df_head`, `df_slice_rows`); grouping (`df_group_count`, `df_group_mean_f64`, returning derived DataFrames). Malformed numeric cells/unknown columns/mismatched column lengths trap deterministically.
- **Demo/test**: `demo/DataFrameAxiom/DataFrameDemo.axproj` references the DataFrame BCL and exports VB-friendly test APIs; `demo/VbDataFrameDemo/VbDataFrameDemo.vbproj` reads `demo/bezdekIris.csv` through those APIs and verifies shape/metadata, cell access, column means/sums, `df_filter`, `df_select`, `df_arrange_f64`, `df_group_count`, `df_group_mean_f64`, CSV write/read roundtrip, and constructor/manipulation self-checks.
- **Build/run**:
  ```bash
  axc build bcl/src/DataFrame/DataFrame.axproj
  axc build demo/DataFrameAxiom/DataFrameDemo.axproj
  dotnet build demo/VbDataFrameDemo/VbDataFrameDemo.vbproj
  demo/VbDataFrameDemo/bin/Debug/net10.0/VbDataFrameDemo.exe
  ```

### 9.11 AXIOM BCL — Statistics (t-test and FDR)
`bcl/src/Stats/Stats.axproj` (`Axiom.BCL.Stats`, `outputType: "staticLibrary"`) provides statistical hypothesis testing built entirely in AXIOM on top of the DataFrame/CSV BCL (`references: ["../DataFrame/DataFrame.axproj"]`, transitively exposing DataFrame and CSV exports).

- **Descriptive statistics**: `stats_mean`, `stats_variance` (sample variance with n-1 denominator), `stats_sd`.
- **Special functions**: `stats_lgamma` (Lanczos log-gamma), `stats_betacf` (continued fraction), `stats_betai` (regularized incomplete beta), `stats_gammp`/`stats_gammq` (regularized lower/upper incomplete gamma via series and continued fraction).
- **Student's t distribution p-values**: `stats_t_pvalue_two_sided(t, df)` via `I_{df/(df+t^2)}(df/2, 1/2)`; `stats_t_pvalue_one_sided(t, df)` (upper tail).
- **t-tests** returning `TTestResult(t, p, df)` = (t statistic, two-sided p-value, degrees of freedom):
  - `stats_t_test_one_sample(xs, mu0)`
  - `stats_t_test_student(a, b)` (pooled / equal variance)
  - `stats_t_test_welch(a, b)` (unequal variance, Welch–Satterthwaite df)
  - `stats_t_test_ind(a, b, equal_var)`
  - `stats_t_test_paired(a, b)` (paired differences)
- **F distribution / F-test**: `stats_f_pvalue_upper(f, df1, df2)` uses `I_{df2/(df2+df1*f)}(df2/2, df1/2)`; `stats_f_pvalue_two_sided(f, df1, df2) = min(1, 2*min(P(F>=f), P(F<=f)))`; `stats_f_test(a, b)` returns `FTestResult(f, p_two_sided, p_upper, df1, df2)` = (f = var(a)/var(b), two-sided p, upper-tail p, df1, df2).
- **Chi-square distribution and tests**: `stats_chisq_pvalue_upper(x, df) = Q(df/2, x/2)`; `stats_chisq_gof(observed, expected)` returns `(chi2, p, df)` with `df = k-1`; `stats_chisq_independence(table)` takes a rectangular `(Vec (Vec F64))` contingency table and returns `(chi2, p, df)` with `df = (r-1)(c-1)`.
- **Fisher exact test**: `stats_fisher_exact(a, b, c, d)` for table `[[a,b],[c,d]]` sums hypergeometric probabilities over the feasible support: returns `(p_two_sided, p_less, p_greater)` where two-sided p sums `P(k) <= P(observed)` (relative tolerance 1e-7), `p_less = P(X <= a)` and `p_greater = P(X >= a)`.
- **FDR**: `stats_fdr_bh(pvalues) -> (Vec F64)` Benjamini-Hochberg adjusted p-values: sort by p (ties by original index), raw `p*m/rank` capped at 1, backward cumulative minimum, returned in the original input order.
- **DataFrame/CSV helpers**: `stats_t_test_df_groups(df, value_col, group_col, group_a, group_b, equal_var)` filters two groups from a DataFrame and runs the t-test; `stats_t_test_csv_groups(path, ...)` loads the CSV through `df_from_csv` first. Invalid/too-small samples, malformed numeric cells, missing columns/empty groups trap deterministically.
- **Demo/test**: `demo/StatsAxiom/StatsDemo.axproj` references the Stats BCL and uses the existing DataFrame/CSV APIs to read `demo/bezdekIris.csv`; `demo/VbStatsDemo/VbStatsDemo.vbproj` verifies Student/Welch/paired/one-sample t statistics, p-values and 12-test BH FDR results against reference values, plus explicit BH ordering/monotonic-correction checks and closed-form/exact reference values for Fisher exact tables, F distribution p-values/F-tests, chi-square upper-tail p-values, goodness-of-fit and independence tests.
- **Build/run**:
  ```bash
  axc build bcl/src/Stats/Stats.axproj
  axc build demo/StatsAxiom/StatsDemo.axproj
  dotnet build demo/VbStatsDemo/VbStatsDemo.vbproj
  demo/VbStatsDemo/bin/Debug/net10.0/VbStatsDemo.exe
  ```

### 9.12 AXIOM BCL — Tensor (TensorFlow-like FP64/FP32/FP16 tensors)
`bcl/src/Tensor/Tensor.axproj` (`Axiom.BCL.Tensor`, `outputType: "staticLibrary"`) provides an immutable tensor library written entirely in AXIOM (independent of the CSV/DataFrame/Stats layers). Tensors are the records `F64Tensor(shape, values)`, `F32Tensor(shape, values)` or `F16Tensor(shape, bits)` (flat row-major data) (rank-0 scalars use an empty shape and one value); every operator copies shape/data and returns a new tensor. F16 elements are IEEE binary16 bit patterns stored in `U16`.

- **Creation**: `tensor_f64_new(shape, values)`, `zeros`, `ones`, `full`, `scalar`, `vector`, `eye(n)`, `arange(start, stop, step)`, `from_rows(rows)` (all mirrored as `tensor_f32_*` and `tensor_f16_*`).
- **Metadata / cast**: `shape`, `ndim`, `size`, `dtype` (`"F64"`/`"F32"`/`"F16"`), `to_vec`, `item`, `tensor_f64_to_f32`, `tensor_f32_to_f64`, `tensor_f64_to_f16`, `tensor_f32_to_f16`, `tensor_f16_to_f64`, `tensor_f16_to_f32`, plus scalar bit helpers `f16_encode(F64)->U16` and `f16_decode(U16)->F64`.
- **Elementwise binary with NumPy/TensorFlow broadcasting** (trailing dimensions, scalar rank-0 included): `add`, `sub`, `mul`, `div`, `maximum`, `minimum`, `pow` (real exponent; negative bases supported for integer exponents).
- **Unary and activations**: `neg`, `abs`, `sqrt`, `exp`, `log`, `sin`, `cos`, `square`, `reciprocal`, `relu`, `sigmoid`, `tanh`, `softmax` (last axis, max-subtracted for numerical stability).
- **Linear algebra**: `matmul` (rank-2), `dot` (rank-1 -> rank-0), `transpose` (reverses all axes; standard matrix transpose at rank 2), `reshape` (supports one `-1` inferred dimension).
- **Reductions**: `reduce_sum`, `reduce_mean`, `reduce_max`, `reduce_min`, `reduce_prod` (all-element -> rank-0); `sum_axis`, `mean_axis`, `max_axis`, `min_axis` (remove the selected axis; negative axes allowed).
- **Indexing**: `at(indices)` (negative indices allowed), `slice(starts, sizes)`, `row(i)`, `concat(other, axis)`.
- **Comparison**: `all_equal`, `all_close(rtol, atol)`.
- **In-place mutation (v2)**: `tensor_f64_set!`/`tensor_f64_acc!`, `tensor_f32_set!`/`tensor_f32_acc!`, `tensor_f16_set!`/`tensor_f16_acc!` take `(t, indices (Vec Int), value)` and return `Unit`; avoid `(set! (at (.values t) i) v)` from referencing projects (`W2006`).
- **FP32**: native `F32` arithmetic in tensors (elementwise math helpers delegate to F64 per the backend's float math builtins and round back to F32); casts between F64 and F32 preserve shape.
- **FP16**: `F16Tensor` stores raw IEEE binary16 bits in `(Vec U16)`. CPU arithmetic uses F32 intermediates and rounds each visible result to binary16 (nearest-even, including subnormals, signed zero, infinity and NaN); CUDA F16 kernels follow the same semantics. `all_close` for F16 takes F64 tolerances on decoded values. The backend lowers `U16` as signed 16-bit storage, so raw bit patterns >= 32768 should be inspected through `f16_decode` (or normalized with `+65536`); use `(toU16 49152)` for high raw literals.
- **CUDA backend**: process-wide `tensor_set_backend("cpu"|"cuda"|"auto")` / `tensor_backend()`, default `"cpu"`. `"cuda"` requires a CUDA device and NVRTC and traps on unsupported/failed GPU work; `"auto"` uses CUDA when available and eligible, otherwise the original CPU path. Elementwise binary/unary ops (rank <= 8 for binary), matmul, dot, full/axis reductions and softmax are offloaded for F64, F32 and F16. Creation, layout/indexing/slicing/concat and comparisons stay on the CPU. Host-resident tensors are uploaded/downloaded per operation; backend results are reproducible per path but cross-backend comparisons should use `all_close` tolerances.
- **Demo/test**: `demo/TensorAxiom/TensorDemo.axproj` references the Tensor BCL, exports VB-friendly wrappers (creation, broadcasting, unary ops, matmul, transpose/reshape, reductions, slice/row/concat/at, softmax, broadcast-bias MLP forward, f32 math/matmul) and an AXIOM selfcheck; `demo/VbTensorDemo/VbTensorDemo.vbproj` validates 255 assertions against analytic reference values and FP32 rounding.
- **Build/run**:
  ```bash
  axc build bcl/src/Tensor/Tensor.axproj
  axc build demo/TensorAxiom/TensorDemo.axproj
  dotnet build demo/VbTensorDemo/VbTensorDemo.vbproj
  demo/VbTensorDemo/bin/Debug/net10.0/VbTensorDemo.exe
  ```

### 9.13 AXIOM BCL — K-Means Clustering (tensor-based)
`bcl/src/KMeans/KMeans.axproj` (`Axiom.BCL.KMeans`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides K-Means clustering implemented on top of `Axiom.BCL.Tensor`.

- **Tensor core**: `kmeans_dist2(x, centroids)` broadcasts `reshape(X, [n 1 d]) - reshape(C, [1 k d])`, squares and applies `sum_axis 2` to produce the `[n k]` squared-distance matrix. `kmeans_update_centroids(x, labels, k, old_centroids)` builds cluster column masks, multiplies `X` by each mask, reduces with `sum_axis 0` and scales by `1/count`; empty clusters keep their previous centroid.
- **Initialization**: `kmeans_kmeanspp_init(x, k, seed)` implements k-means++ with a deterministic LCG PRNG (seeded by the caller).
- **Assignment/inertia**: `kmeans_assign(x, centroids) -> (Vec Int)` selects each row's nearest centroid; `kmeans_inertia(x, centroids, labels) -> F64` sums squared distances for the labels.
- **Fit/predict**: `kmeans_fit_tensor(x, k, max_iters, seed)` and flat-array `kmeans_fit(x_flat, n, d, k, max_iters, seed)` return `KMeansResult(labels, centroids, inertia, iterations)`. `kmeans_predict_tensor` / `kmeans_predict` assign new points to existing centroids.
- **Debugging on Iris**: `demo/KMeansAxiom/KMeansDemo.axproj` references KMeans and DataFrame/CSV BCLs, reads `demo/bezdekIris.csv` via `df_from_csv`/`df_col_f64` (columns D1..D4), and exports fit, predict and purity APIs (purity compares cluster labels to the class column). `demo/VbKMeansDemo/VbKMeansDemo.vbproj` verifies nearest-centroid assignment, independently recomputed WCSS/inertia, purity, prediction consistency, deterministic same-seed output, and k=2 vs k=3 inertia ordering. For k=3, seed 7: inertia `78.85144142614598`, purity `0.8933333333333333`.
- **Build/run**:
  ```bash
  axc build bcl/src/KMeans/KMeans.axproj
  axc build demo/KMeansAxiom/KMeansDemo.axproj
  dotnet build demo/VbKMeansDemo/VbKMeansDemo.vbproj
  demo/VbKMeansDemo/bin/Debug/net10.0/VbKMeansDemo.exe
  ```

### 9.14 AXIOM BCL — Multilayer Perceptron (tensor-based)
`bcl/src/Mlp/Mlp.axproj` (`Axiom.BCL.Mlp`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides a single-hidden-layer MLP classifier built with `Axiom.BCL.Tensor` operators.

- **Model**: `MlpModel(w1, b1, w2, b2, hidden_act)` = `(W1, b1, W2, b2, hidden_act)`; `W1 [in hidden]`, `b1 [hidden]`, `W2 [hidden out]`, `b2 [out]`, `hidden_act` 0 = tanh, 1 = sigmoid. `mlp_model_init(in_dim, hidden_dim, out_dim, hidden_act, seed)` initializes Xavier-uniform weights with a deterministic LCG PRNG and zero biases.
- **Forward**: `mlp_forward_logits(model, x)` and `mlp_predict_proba(model, x)` compute dense layers with matmul and broadcast bias add, hidden activation, and final softmax (`[batch out]`). Accessors `mlp_w1`, `mlp_b1`, `mlp_w2`, `mlp_b2`, `mlp_hidden_act` expose the fields.
- **Loss/labels**: `mlp_one_hot(labels, classes)`, `mlp_cross_entropy(probs, y)` (clips probabilities at 1e-12, sums `y*log(p)` and divides by batch), `mlp_loss(model, x, y)`.
- **Prediction/metrics**: `mlp_predict(model, x) -> (Vec Int)` (row-wise argmax), `mlp_accuracy(model, x, labels) -> F64`.
- **Training**: `mlp_train_step(model, x, y, lr)` performs one full-batch gradient-descent step: `dlogits = (probs - y)/batch`, `dW2 = a1^T @ dlogits`, `db2 = sum_axis(dlogits, 0)`, `da1 = dlogits @ W2^T`, `dz1 = da1 * act'(a1)` (tanh: `1 - a1^2`; sigmoid: `a1*(1-a1)`), `dW1 = X^T @ dz1`, `db1 = sum_axis(dz1, 0)`, followed by tensor parameter updates. `mlp_fit(model, x, y, epochs, lr)` repeats the step.
- **Iris flow**: `demo/MlpTensorAxiom/MlpTensorDemo.axproj` reads `demo/bezdekIris.csv` through the DataFrame/CSV BCL, standardizes the four features using tensor mean/sqrt/div operators, builds a stratified 120-train / 30-test split, trains the MLP and exports metrics (train/test accuracy, initial/final loss) plus test labels, predictions and probabilities. `demo/VbMlpTensorDemo/VbMlpTensorDemo.vbproj` verifies XOR selfcheck learning, loss decrease, accuracy, confusion matrix, probability normalization/argmax and same-seed determinism. With `4 -> 16 tanh -> 3`, 600 epochs, lr 0.5, seed 42: train accuracy `0.9833333333333333`, test accuracy `0.9666666666666667`.
- **Build/run**:
  ```bash
  axc build bcl/src/Mlp/Mlp.axproj
  axc build demo/MlpTensorAxiom/MlpTensorDemo.axproj
  dotnet build demo/VbMlpTensorDemo/VbMlpTensorDemo.vbproj
  demo/VbMlpTensorDemo/bin/Debug/net10.0/VbMlpTensorDemo.exe
  ```

### 9.14b AXIOM BCL — CNN, GNN, SNN and LNN neural models
Three additional AXIOM-only static libraries build on `Axiom.BCL.Tensor` (`references: ["../Tensor/Tensor.axproj"]`) and therefore inherit its CPU default and optional CUDA backend for Tensor operations:

- **`bcl/src/Cnn/Cnn.axproj` (`Axiom.BCL.Cnn`)**: NHWC input `[batch, H, W, Cin]` -> valid conv2d `[K, K, Cin, Cout]` + bias -> ReLU -> 2x2 stride-2 max-pool -> flatten -> dense + softmax. `CnnModel(conv_w, conv_b, dense_w, dense_b)`. Public API: `cnn_model_init(in_h, in_w, in_channels, kernel_size, out_channels, classes, seed)`, accessors, `cnn_forward_logits`, `cnn_predict_proba`, `cnn_predict`, `cnn_one_hot`, `cnn_cross_entropy`, `cnn_loss`, `cnn_accuracy`, `cnn_train_step`, `cnn_fit` (full-batch backprop through dense, ReLU, max-pool and convolution).
- **`bcl/src/Gnn/Gnn.axproj` (`Axiom.BCL.Gnn`)**: two-layer GCN `H = ReLU(A_norm * X * W1 + b1)`, `logits = A_norm * H * W2 + b2`, softmax. `gnn_normalize_adjacency(adj)` computes `D^-1/2 (A + I) D^-1/2`; `GnnModel = (W1, b1, W2, b2)`. Public API: `gnn_model_init(in_features, hidden, classes, seed)`, accessors, `gnn_normalize_adjacency`, `gnn_forward_logits`, `gnn_predict_proba`, `gnn_predict`, `gnn_one_hot`, `gnn_cross_entropy`, `gnn_loss`, `gnn_accuracy`, `gnn_train_step`, `gnn_fit`; supervised loss/gradients use a non-negative node mask `(Vec F64)`, prediction covers all nodes.
- **`bcl/src/Snn/Snn.axproj` (`Axiom.BCL.Snn`)**: feedforward LIF spiking network over input `[batch, timesteps, in_dim]`. Each layer: `U_t = beta * V_{t-1} + (S_prev_t * W + b)`, `S_t = (U_t > threshold)`, reset-by-subtraction `V_t = U_t - threshold * S_t`; readout is mean firing rate over time + softmax. `SnnModel = (W1, b1, W2, b2, beta, threshold)`. Public API: `snn_model_init(in_dim, hidden, out_dim, beta, threshold, seed)`, accessors, `snn_output_spikes`, `snn_output_rates`, `snn_predict_proba`, `snn_one_hot`, `snn_cross_entropy`, `snn_loss`, `snn_predict`, `snn_accuracy`, `snn_train_step`, `snn_fit`; training uses a fast-sigmoid surrogate derivative and BPTT.
- **`bcl/src/Lnn/Lnn.axproj` (`Axiom.BCL.Lnn`)**: input-dependent liquid time-constant recurrent network on `[batch, timesteps, in_dim]`: `z_t = x_t * W_in + h_{t-1} * W_rec + b`, `g_t = sigmoid(x_t * W_gate + h_{t-1} * U_gate + b_gate)`, `h_t = (1 - g_t*dt) h_{t-1} + (g_t*dt) tanh(z_t)`, temporal mean readout + softmax. `LnnModel = (W_in, W_rec, W_gate, U_gate, b, b_gate, W_out, b_out, dt)` with `0 < dt <= 1`. Public API: `lnn_model_init`, accessors, `lnn_hidden_states`, `lnn_forward_logits`, `lnn_predict_proba`, `lnn_one_hot`, `lnn_cross_entropy`, `lnn_loss`, `lnn_predict`, `lnn_accuracy`, `lnn_train_step`, `lnn_fit` (full BPTT through liquid gate and recurrence).

Dense/propagation matmuls, reductions, softmax and gradient Tensor expressions use the standard Tensor operators (and CUDA when the Tensor backend selects it); convolution/max-pool and LIF temporal loops are AXIOM code. Deterministic Xavier-uniform initialization uses a caller-supplied LCG seed. Validation suite: `test/Valid/NeuralNetsAudit/NeuralNetsAudit.axproj` via `axc audit`.

### 9.14c AXIOM BCL — Transformer, BERT, T5 and NLP tokenizer
- **`bcl/src/Transformer/Transformer.axproj` (`Axiom.BCL.Transformer`)**: LayerNorm, RMSNorm, GELU, sinusoidal positions, embedding lookup/scaling, scaled dot-product and multi-head attention with additive/causal masks, position-wise FFN (ReLU/GELU/tanh), post-LN encoder layer and argmax helper for rank-2 token sequences.
- **`bcl/src/Bert/Bert.axproj` (`Axiom.BCL.Bert`)**: two-layer post-LN BERT encoder with token/position/segment embeddings, CLS pooler, classification head and tied-embedding masked-language-model head (`bert_mlm_logits`, `bert_mlm_predict`, `bert_apply_mlm_mask`). Forward inference only.
- **`bcl/src/T5/T5.axproj` (`Axiom.BCL.T5`)**: one-block T5-style encoder/decoder with shared embeddings, pre-RMSNorm, bucketed relative position bias, causal decoder self-attention, cross-attention, gated FFN, tied LM head and `t5_greedy_decode`. Forward inference only.
- **`bcl/src/Nlp/Nlp.axproj` (`Axiom.BCL.Nlp`)**: loads Hugging Face `tokenizer.json` + `tokenizer_config.json` (bundled DeepSeek tokenizer: vocab size 128815, bos 0, eos/pad 1, unk -1), implements GPT-2 byte-level BPE encode/decode, special/added token lookup, practical pre-tokenization, UTF-8 mapping, batching and padding/mask/sliding-window utilities. Input data directory: `bcl/data/hugging_face_tokenizer`.
- **Validation**: `test/Valid/TransformersNlpAudit/TransformersNlpAudit.axproj` (`axc audit`) checks Transformer primitives, BERT/T5 forward shapes and optional CUDA parity, tokenizer loading and multilingual/special-token roundtrips.

### 9.15 AXIOM BCL — Json and DebugAudit
`bcl/src/Json/Json.axproj` (`Axiom.BCL.Json`, `outputType: "staticLibrary"`) provides RFC 8259 JSON
parsing, DOM queries, compact/pretty serialization and document builders in pure AXIOM. A document is
a flat node table `(Vec JsonNode)` where `JsonNode = (kind Str, text Str, key Str, parent Int)` with root index 0.
API: `json_parse`, `json_stringify`, `json_pretty`, `json_node_count`, `json_kind`, `json_text`,
`json_key`, `json_parent`, `json_child_count`, `json_child_at`, `json_get`, `json_value_str/int/f64/bool`,
`json_quote`, `json_string`, `json_int`, `json_f64`, `json_bool`, `json_null`, `json_array`,
`json_object`, `json_object_from_pairs`.

`bcl/src/DebugAudit/DebugAudit.axproj` (`Axiom.BCL.DebugAudit`, `references: ["../Json/Json.axproj"]`)
mirrors scibASIC `DebugAudit.vb`: variable captures, conditional checks, assertions, timing scopes,
marks, bounded event buffer, `Dump` and JSON reports. Its API is annotated with the five compiler-active
annotations `[@conditional "DEBUG"]`, `[@caller_arg]`, `[@caller_file]`, `[@caller_line]`,
`[@caller_member]` (see Section 2.5 for lexical rules and `bcl/skill/debug-audit.md` for usage).
`axc audit` discovers `[@test]` / `[@audit_setup]` / `[@audit_teardown]` / `[@audit_skip]` annotations
at compile time, synthesizes a runner, defines `DEBUG` by default, compiles the user sources together
with the `bcl/src/Json/json_*.axm` and `bcl/src/DebugAudit/audit_*.axm` sources, and executes the audit suite:
```bash
axc build bcl/src/Json/Json.axproj
axc build bcl/src/DebugAudit/DebugAudit.axproj
axc --annotations test/Valid/debug_audit_selfcheck.axm
axc audit test/Valid/debug_audit_selfcheck.axm --report report.json
```

### 9.16 AXIOM BCL — XML, HTML and YAML document libraries
`bcl/src/Xml/Xml.axproj` (`Axiom.BCL.Xml`), `bcl/src/Html/Html.axproj` (`Axiom.BCL.Html`) and
`bcl/src/Yaml/Yaml.axproj` (`Axiom.BCL.Yaml`, referencing `../Json/Json.axproj`) provide pure-AXIOM
document parsing, DOM queries, serialization and document builders; all three are static libraries
(`outputType: "staticLibrary"`).

- **XML** (`xml_parse`, `xml_serialize`, `xml_pretty`, `xml_escape`, `xml_escape_attr`, `xml_element`, `xml_document`, `xml_node_count`, `xml_kind`, `xml_name`, `xml_text`, `xml_attrs`, `xml_parent`, `xml_child_count`, `xml_child_at`, `xml_attr`, `xml_find`, `xml_inner_text`): flat node table `(Vec XmlNode)` = `(kind name text attrs parent)`, root 0 is a document node; supports elements, self-closing tags, quoted attributes, comments, CDATA, numeric/predefined entities and skips processing instructions.
- **HTML** (`html_parse`, `html_serialize`, `html_pretty`, `html_escape`, `html_escape_attr`, `html_element`, `html_document`, `html_node_count`, `html_kind`, `html_tag`, `html_text`, `html_attrs`, `html_parent`, `html_child_count`, `html_child_at`, `html_attr`, `html_find`, `html_inner_text`): tolerant HTML5 parsing with lowercase tag/attribute names, DOCTYPE, comments, void elements (`br`, `img`, `input`, ...), boolean/unquoted attributes, entities and unbalanced closing tags.
- **YAML** (`yaml_parse`, `yaml_stringify`, `yaml_pretty`, `yaml_node_count`, `yaml_kind`, `yaml_text`, `yaml_key`, `yaml_parent`, `yaml_child_count`, `yaml_child_at`, `yaml_get`, `yaml_value_str/int/f64/bool`, `yaml_quote`, `yaml_string`, `yaml_int`, `yaml_f64`, `yaml_bool`, `yaml_null`, `yaml_array`, `yaml_object`, `yaml_object_from_pairs`): same flat node table as Json, root 0 is the root value; supports indentation-based mappings/sequences, compact `- key: value` items, quoted/plain scalars with null/bool/number typing, `#` comment lines and JSON-subset flow collections `[...]` / `{...}`.
- **Build and DebugAudit tests**:
  ```bash
  axc build bcl/src/Xml/Xml.axproj
  axc build bcl/src/Html/Html.axproj
  axc build bcl/src/Yaml/Yaml.axproj
  axc audit test/Valid/BclFormatsAudit/BclFormatsAudit.axproj --report report.json
  ```
  `axc audit` on a `.axproj` recursively includes the `.axm` sources of its `references` (deduplicated with the Json/DebugAudit BCL sources), so a single test project can exercise several referenced BCL static libraries with `[@test]` functions and produce a DebugAudit JSON report.

### 9.17 AXIOM .NET (CoreCLR) Hosting (`src/DotNetHost`)
The `src/DotNetHost` executable AXIOM project makes a compiled AXIOM program the native host of the .NET runtime using the netcore-hosting protocol (`hostfxr` + `load_assembly_and_get_function_pointer`), so AXIOM code can call compiled .NET functions and use .NET BCL APIs.

- **Compiler intrinsics** (implemented in `LlvmIRGenerator.DotNet.vb`, backed by the embedded C runtime bridge in `axiom_rt.c`; no link-time dependency on nethost/hostfxr):
  - `(__dotnet_probe)` -> `Str`: `"ok: <hostfxr path>"` or `"unavailable: <reason>"`. Locates `hostfxr.dll` from `AXM_DOTNET_HOSTFXR`, `AXM_DOTNET_ROOT`, `DOTNET_ROOT_X64`/`DOTNET_ROOT`, `%ProgramFiles%\dotnet\host\fxr\*` and `dotnet.exe` on `PATH` (highest installed hostfxr version).
  - `(__dotnet_start runtimeConfigPath)` -> `Int`: converts the path to an absolute path, calls `hostfxr_initialize_for_runtime_config` and `hostfxr_get_runtime_delegate(hdt_load_assembly_and_get_function_pointer)`; returns `0` on success, nonzero on failure (`(__dotnet_error)` returns details).
  - `(__dotnet_resolve assemblyPath typeName methodName)` -> `Int`: calls `load_assembly_and_get_function_pointer` with `UNMANAGEDCALLERSONLY_METHOD` and returns the native function pointer as a handle (`0` on failure; the method must be public static and marked `[UnmanagedCallersOnly]`, e.g. type `"Namespace.Class, AssemblyName"`).
  - `(__dotnet_bind handle)` (requires an expected function type `(-> ...)`, e.g. a `let` annotation `(let ((f (-> Int Int Int) (__dotnet_bind h))) ...)`) -> typed AXIOM function value. The handle is wrapped as a zero-capture AXIOM closure, so calls use the closure word ABI `int64_t Method(void* closure, int64_t word0, ...)`: `Int`/`Bool` pass raw words, `F64` passes IEEE-754 bits, `Str` passes UTF-8 `const char*`; the return value uses the same encoding. Managed methods declare `static long Method(IntPtr closure, long a, ...)` with `CallConvs = new[] { typeof(CallConvCdecl) }`.
- **Runtime config**: `hostfxr_initialize_for_runtime_config` is initialized from the managed bridge assembly's generated `*.runtimeconfig.json` (set `<EnableDynamicLoading>true</EnableDynamicLoading>` in the managed class library); for .NET 10 the config requests `Microsoft.NETCore.App 10.0.0` with `LatestMinor` roll-forward (resolves to an installed .NET 10 runtime such as `10.0.16`). Resolved function pointers stay valid for the process lifetime; strings returned from managed code are allocated with `Marshal.StringToCoTaskMemUTF8` and intentionally live for the process lifetime.
- **Project layout**: `src/DotNetHost/DotNetHost.axproj` (`outputType: "executable"`) with `dotnet_host.axm` (host self-test), `managed/Axiom.DotNetHost.Managed.csproj` (BCL bridge: runtime info, `Math`, `String`, SHA-256, `BigInteger`, `System.Text.Json`, LINQ), and `sample/Axiom.DotNetHost.SampleLib.csproj` (a separately compiled .NET function library resolved at run time).
- **Build and test** (from the repository root):
  ```powershell
  dotnet build src/DotNetHost/managed/Axiom.DotNetHost.Managed.csproj -c Release
  dotnet build src/DotNetHost/sample/Axiom.DotNetHost.SampleLib.csproj -c Release
  dist/bin/axc.exe run src/DotNetHost/DotNetHost.axproj
  # or the complete self-check:
  powershell -ExecutionPolicy Bypass -File src/DotNetHost/run-test.ps1
  ```
  The host prints the located `hostfxr`, `runtime: .NET 10.0.16|...`, and passes assertions for BCL calls, compiled .NET function calls and the `DOTNETHOST OK` marker; the process exits `0`.

### 9.18 CLI v2 Framework (`Axiom.BCL.CommandLine`, `axc cli`)
`bcl/src/CommandLine` (`Axiom.BCL.CommandLine`, static library) is the AXIOM counterpart of `Microsoft.VisualBasic.CommandLine` (scibasic.net), implementing the **v2 architecture**: subcommands are ordinary AXIOM `defn`s with concrete typed parameters and annotation metadata replaces .NET reflection/XML docs. See `bcl/skill/command-line.md` for the complete guide and examples (`test/Valid/cli_v2_demo.axm`, `test/Valid/cli_v2_hooks.axm`, `test/Valid/CliFrameworkAudit`).

- **Annotations** (compile-time CLI metadata, validated by `axc cli`; errors are `P0111`):
  - `[@cli "Tool" "Description"]` on `(module ...)` — CLI container marker.
  - `[@export_api "/greet"]` on a command `defn` returning `Int` (exit code) or `Unit`; `[@description "..."]`, `[@usage "..."]`, `[@example "..."]`, `[@note "..."]` provide help text.
  - `[@argument "--name" "Who to greet." [default]]` on a parameter: CLI token, description and optional default literal (a supplied default makes the parameter optional); `[@parameter "--alias"]` is the alias-only form. Without an annotation the token is `--` + parameter name with `_` -> `-`.
  - Supported parameter types: `Str`, `Int`, `F64`, `Bool` and `(Opt Str)`, `(Opt Int)`, `(Opt F64)`, `(Opt Bool)`. `Bool` is a bare switch (default `false`; `--flag=false`/`--flag false`/`--flag 0` accepted); `(Opt T)` defaults to `None`; required parameters trap at invocation when missing (`missing the required argument(--name) ...`); `--aa-bb` matches parameter `aa_bb` (prefix trimmed, `-` matched as `_`, case-insensitive).
  - Hooks: `[@execute_empty]` (`-> Int`/`Unit`, no params), `[@execute_file]` (`(path Str) -> Int`/`Unit`), `[@execute_not_found]` (`(cmd Str) -> ...`) and `[@execute_query]` (`(term Str) -> ...`); hooks access the parsed current command line via `cli_current`/`cli_current_get`/`cli_current_has_flag`.
- **`axc cli <file.axm|file.axproj> [--out <exe>] [--emit-runner <runner.axm>] [--ir-out <file.ll>] [--diags=json]`**: collects the input sources (for `.axproj`, its own sources plus referenced BCL sources), parses annotations into a CLI model, generates a dispatcher `main` and compiles it together with the `bcl/src/CommandLine/` sources (`cli_*.axm`) into a native executable (default `<stem>.cli.exe`). User sources must not define `main`.
- **Generated dispatcher** reads OS arguments with the prelude builtin `(command_line_args)` -> `(Vec Str)` (process arguments after the executable name), parses them with `cli_parse_argv`, binds each command's typed parameters and calls the target `defn`. Built-ins: no args -> `[@execute_empty]` hook or help summary; `?` / `??` / `--help` -> summary or command help (unknown query uses `[@execute_query]` or suggestions); `??term` -> help/suggestions for `term`; `man` prints a Markdown manual (`man --out <path>` writes it); unknown commands run `[@execute_file]` for existing files/URLs, else `[@execute_not_found]`, else print Levenshtein/substring suggestions or a `Bad command` message.
- **Parser library API** (all exported through `Axiom.BCL.CommandLine.h`/`.lib` for AXIOM, C and C++): `cli_parse_string`, `cli_parse_argv`, `cli_parse_os_argv`, `cli_tokenize`; `cli_name`, `cli_get`, `cli_has_param`, `cli_has_flag`, `cli_has`, `cli_require`, `cli_tokens`, `cli_params`, `cli_param_names`, `cli_bool_flags`, `cli_single_value`, `cli_env`, `cli_env_has`, `cli_env_names`; typed binding `cli_bind_str/int/f64/bool`, `cli_bind_str_or/int_or/f64_or`, `cli_opt_str/int/f64/bool`; `cli_help_command`, `cli_help_arguments`, `cli_help_summary`, `cli_help_manual`, `cli_related_commands`, `cli_help_suggest`; current context `cli_set_current`, `cli_current`, `cli_current_get`, `cli_current_has_flag`. Parsed command lines are `(Map Str Str)` values (opaque `void*` in C; UTF-8 `const char*` strings are runtime-owned).
- **Parsing semantics**: whitespace split outside double quotes; outer double quotes stripped; `key=value`/`--key=value` split on the first unescaped `=` (not inside URLs or after `/@set`); bare switches (`-`/`/` prefix, not numeric, at most one `/`) go to `BoolFlags`; duplicate parameter keys trap; `/@set k=v;k2='v;v'` defines case-insensitive environment variables with `$name` interpolation in lookup values (`\$` escapes `$`).
- **Build/publish**: `axc build bcl/src/CommandLine/CommandLine.axproj` emits `bin/Axiom.BCL.CommandLine.{ll,obj,lib,h}`; `scripts/publish-bcl.ps1` publishes the header/library to `dist/include` and `dist/lib` for C/C++ consumers.
### 9.19 AXIOM BCL — Fuzzy C-Means (tensor-based)
`bcl/src/FuzzyCmeans/FuzzyCmeans.axproj` (`Axiom.BCL.FuzzyCmeans`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides Fuzzy C-Means clustering built on `Axiom.BCL.Tensor`.

- **Fuzzy model**: memberships `U [n c]` in `[0,1]` with row sums 1, fuzzifier `m > 1`, centers `v_j = sum_i u_ij^m x_i / sum_i u_ij^m`, membership update `u_ij = (max(d2_ij, 1e-12))^(-1/(m-1))` normalized per row, and objective `J_m = sum_i sum_j u_ij^m ||x_i - v_j||^2`.
- **Tensor core**: `fcm_dist2` broadcasts `reshape(X, [n 1 d]) - reshape(C, [1 c d])`, squares and applies `sum_axis 2` to get `[n c]` squared distances; `fcm_update_centers` uses `pow` + `sum_axis 0` + `matmul(transpose(W), X)` + broadcast division; `fcm_update_memberships` uses elementwise `pow` and row-normalization; `fcm_init_memberships` creates deterministic positive random rows (LCG seeded by caller) normalized to sum to 1.
- **Fit/predict**: `fcm_fit_tensor(x, c, m, max_iters, eps, seed)` and flat `fcm_fit(x_flat, n, d, c, m, max_iters, eps, seed)` return `FcmResult(memberships, centers, objective, iterations)`. `fcm_predict_memberships_tensor` / `fcm_predict_memberships` compute memberships for new points; `fcm_predict_labels` / `fcm_memberships_to_labels` return argmax cluster labels.
- **Iris test flow**: `demo/FuzzyCmeansAxiom/FuzzyCmeansDemo.axproj` reads `demo/bezdekIris.csv` via `df_from_csv`/`df_col_f64` and exports fit/labels/predict/purity APIs; `demo/VbFuzzyCmeansDemo/VbFuzzyCmeansDemo.vbproj` independently recomputes weighted centers and objective, checks membership validity, labels, purity, prediction and determinism. For `c=3, m=2, max_iters=100, eps=1e-6, seed=7`: objective `60.505710629536594`, 35 iterations, cluster sizes 50/40/60, purity `0.8933333333333333`.
- **Build/run**:
  ```bash
  axc build bcl/src/FuzzyCmeans/FuzzyCmeans.axproj
  axc build demo/FuzzyCmeansAxiom/FuzzyCmeansDemo.axproj
  dotnet build demo/VbFuzzyCmeansDemo/VbFuzzyCmeansDemo.vbproj
  demo/VbFuzzyCmeansDemo/bin/Debug/net10.0/VbFuzzyCmeansDemo.exe
  ```

### 9.20 AXIOM BCL — DBSCAN (tensor-based)
`bcl/src/Dbscan/Dbscan.axproj` (`Axiom.BCL.Dbscan`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides density-based spatial clustering of applications with noise built on `Axiom.BCL.Tensor`.

- **Distance/neighborhood**: `dbscan_dist2(x)` computes the `[n n]` pairwise squared Euclidean distance matrix with tensor broadcasting (`reshape X [n 1 d] - reshape X [1 n d]`, square, `sum_axis 2`); `dbscan_region_query(dist2, point, eps)` returns sorted neighbor indices with squared distance `<= eps^2` (including the point itself).
- **Fit**: `dbscan_fit_tensor(x, eps, min_pts)` and flat `dbscan_fit(x_flat, n, d, eps, min_pts)` return `DbscanResult(labels, clusters)`, where labels are `-1` for noise and `0..k-1` for clusters. Points whose `eps`-neighborhood has at least `min_pts` points are core points; clusters are formed by deterministic density-connected expansion, border points join a same-cluster core point's cluster, and all other points are noise.
- **Iris test flow**: `demo/DbscanAxiom/DbscanDemo.axproj` reads `demo/bezdekIris.csv` via DataFrame/CSV and exports fit/purity APIs; `demo/VbDbscanDemo/VbDbscanDemo.vbproj` independently validates core/border/noise/connectivity properties, purity, determinism and a second parameter set. For `eps=0.4, min_pts=4`: 4 clusters, 25 noise, 125 clustered, purity `0.976`; for `eps=0.3, min_pts=2`: 21 clusters, 43 noise, purity `106/107`.
- **Build/run**:
  ```bash
  axc build bcl/src/Dbscan/Dbscan.axproj
  axc build demo/DbscanAxiom/DbscanDemo.axproj
  dotnet build demo/VbDbscanDemo/VbDbscanDemo.vbproj
  demo/VbDbscanDemo/bin/Debug/net10.0/VbDbscanDemo.exe
  ```
### 9.21 AXIOM BCL — Hierarchical Clustering / Dendrogram (tensor-based)
`bcl/src/Hclust/Hclust.axproj` (`Axiom.BCL.Hclust`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides agglomerative hierarchical clustering and dendrogram operations built on `Axiom.BCL.Tensor`.

- **Distance matrix**: `hclust_dist2(x)` computes the `[n n]` pairwise squared Euclidean distance matrix with tensor broadcasting (`reshape X [n 1 d] - reshape X [1 n d]`, square, `sum_axis 2`).
- **Linkage methods** (`method Int`): `0 = single` (min), `1 = complete` (max), `2 = average` (UPGMA arithmetic mean of distances), `3 = Ward` (squared-distance minimum-variance Lance-Williams update with `sqrt` merge distance). The algorithm deterministically scans the closest active pair and updates active-cluster distances.
- **Linkage matrix**: `hclust_linkage_tensor(x, method) -> F64Tensor [(n-1) 4]` and flat `hclust_linkage(x_flat, n, d, method) -> (Vec F64)` return row-major rows `(left_child_id, right_child_id, merge_distance, cluster_size)`; leaves are node ids `0..n-1`, merge `r` creates node `n+r`, and distances are non-decreasing.
- **Cuts**: `hclust_cut_k(linkage, n, k) -> (Vec Int)` cuts into exactly `k` clusters (`1 <= k <= n`) via union-find over the first `n-k` merges; `hclust_cut_height(linkage, n, height) -> (Vec Int)` merges all rows with distance `<= height`. Cluster labels are assigned `0..k-1` in order of first leaf appearance.
- **Iris test flow**: `demo/HclustAxiom/HclustDemo.axproj` reads `demo/bezdekIris.csv` via DataFrame/CSV and exports linkage/cut/purity APIs; `demo/VbHclustDemo/VbHclustDemo.vbproj` verifies dendrogram structure, merge sizes, non-decreasing distances, root size, height cuts, determinism and all four linkage methods. Average linkage `k=3`: sizes 50/64/36, purity `0.9066666666666666`, last merge distance `4.062682686118028`; single/complete/ward k=3 purities `0.68`, `0.84`, `0.8933333333333333`.
- **Build/run**:
  ```bash
  axc build bcl/src/Hclust/Hclust.axproj
  axc build demo/HclustAxiom/HclustDemo.axproj
  dotnet build demo/VbHclustDemo/VbHclustDemo.vbproj
  demo/VbHclustDemo/bin/Debug/net10.0/VbHclustDemo.exe
  ```
### 9.22 AXIOM BCL — t-SNE Dimensionality Reduction (tensor-based)
`bcl/src/Tsne/Tsne.axproj` (`Axiom.BCL.Tsne`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides t-SNE built on `Axiom.BCL.Tensor`.

- **Distances/affinities**: `tsne_pairwise_d2(x)` computes the `[n n]` squared Euclidean distance matrix with tensor broadcasting; `tsne_affinities(d2, perplexity)` binary-searches per-point Gaussian precision `beta_i` so the conditional distribution `p_{j|i} ~ exp(-beta_i d2_ij)` has entropy `log(perplexity)` and returns the symmetrized matrix `P_ij = (p_{j|i}+p_{i|j})/(2n)`.
- **Embedding**: `tsne_fit_tensor(x, perplexity, max_iters, learning_rate, seed)` and flat `tsne_fit(x_flat, n, d, perplexity, max_iters, learning_rate, seed)` return `TsneResult(embedding, loss)`. Deterministic LCG initialization in `[-1e-4,1e-4]`; Student-t low-dimensional similarities `w_ij=(1+d2_ij)^(-1)`, `Q_ij = w_ij / sum_{a!=b} w_ab`; full-batch momentum gradient descent with early exaggeration 12 for the first third of iterations (momentum 0.5), then exaggeration 1 (momentum 0.8).
- **Iris test flow**: `demo/TsneAxiom/TsneDemo.axproj` reads `demo/bezdekIris.csv` via DataFrame/CSV and exports affinity/embedding APIs; `demo/VbTsneDemo/VbTsneDemo.vbproj` verifies affinity symmetry/unit sum, embedding quality/determinism and a second parameter set. `perplexity=30, max_iters=600, lr=50, seed=42`: KL `0.13893515778377455`, centroid accuracy `0.9466666666666667`, 5-NN agreement `0.9533333333333334`.
- **Build/run**:
  ```bash
  axc build bcl/src/Tsne/Tsne.axproj
  axc build demo/TsneAxiom/TsneDemo.axproj
  dotnet build demo/VbTsneDemo/VbTsneDemo.vbproj
  demo/VbTsneDemo/bin/Debug/net10.0/VbTsneDemo.exe
  ```

### 9.23 AXIOM BCL — UMAP Dimensionality Reduction (tensor-based)
`bcl/src/Umap/Umap.axproj` (`Axiom.BCL.Umap`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides a UMAP-style fuzzy-graph embedding built on `Axiom.BCL.Tensor`.

- **Fuzzy graph**: `umap_dist2(x)` gives `[n n]` squared distances; `umap_fuzzy_graph(x, n_neighbors)` selects `k` nearest neighbors per point deterministically, sets `rho_i` to the nearest-neighbor distance, binary-searches `sigma_i` so `sum_j exp(-max(d_ij-rho_i,0)/sigma_i) = log2(k)`, and symmetrizes via fuzzy union `w_ij = v_{j|i}+v_{i|j}-v_{j|i}*v_{i|j}`.
- **Embedding**: `umap_fit_tensor(x, n_neighbors, max_iters, learning_rate, seed)` and flat `umap_fit(x_flat, n, d, n_neighbors, max_iters, learning_rate, seed)` return `UmapResult(embedding, loss)`. Deterministic LCG init in `[-0.1,0.1]`; default UMAP low-dimensional curve `q=1/(1+a*d^(2b))` with `a=1.5769434603113077`, `b=0.8950608781227859`; full-batch momentum gradient descent (0.9) with per-point gradient-norm clipping to 1.0.
- **Iris test flow**: `demo/UmapAxiom/UmapDemo.axproj` reads `demo/bezdekIris.csv` via DataFrame/CSV and exports graph/embedding APIs; `demo/VbUmapDemo/VbUmapDemo.vbproj` verifies graph symmetry/diagonal/weight bounds/total weight, embedding quality/determinism and a second parameter set. `n_neighbors=15, max_iters=300, lr=0.1, seed=42`: graph total weight `922.0247902356496`, loss `854.8430232092066`, centroid accuracy `0.9666666666666667`, 5-NN agreement `0.956`.
- **Build/run**:
  ```bash
  axc build bcl/src/Umap/Umap.axproj
  axc build demo/UmapAxiom/UmapDemo.axproj
  dotnet build demo/VbUmapDemo/VbUmapDemo.vbproj
  demo/VbUmapDemo/bin/Debug/net10.0/VbUmapDemo.exe
  ```

### 9.24 AXIOM BCL — NetCDF Classic Read/Write (DataFrame <-> NetCDF)
`bcl/src/NetCdf/NetCdf.axproj` (`Axiom.BCL.NetCdf`, `outputType: "staticLibrary"`, `references: ["../DataFrame/DataFrame.axproj"]`) implements a NetCDF classic (CDF-1 / CDF-2) binary container reader/writer in AXIOM, bridging `Axiom.BCL.DataFrame` with NetCDF files so a DataFrame loaded from NetCDF is a unified data source for the other BCL algorithms.

- **Runtime/prelude binary support**: `src/Axiom/Runtime/axiom_rt.c` adds `axm_read_binary`/`axm_write_binary` (byte buffers `(Vec Int)`), `axm_bytes_to_str_range`, `axm_str_to_bytes`, big-endian `axm_bytes_push_*` (`u8/u16/u32/i32/i64/f32/f64/bytes/str`) and `axm_bytes_get_*` (`u8/i8/u16/i16/u32/i32/i64/f32/f64`); the LLVM prelude exposes them as `read_binary`, `write_binary`, `bytes_slice_str`, `str_to_bytes`, `bytes_push_*!` and `bytes_get_*`.
- **Core (`netcdf_format.axm`, `netcdf_access.axm`, `netcdf_builder.axm`)**: parses/built CDF headers (`magic "CDF" + version`, `numrecs`, dimension/attribute/variable lists with 4-byte padding), resolves fixed and unlimited (record) dimensions, computes record strides for interleaved record variables, and decodes elements for `NC_BYTE(1)`, `NC_CHAR(2)`, `NC_SHORT(3)`, `NC_INT(4)`, `NC_FLOAT(5)`, `NC_DOUBLE(6)`. CDF-1 uses 4-byte `begin` offsets; CDF-2 uses 8-byte `begin` offsets.
- **Public API (`netcdf_api.axm`, `netcdf_df_read.axm`, `netcdf_df_write.axm`)**: `nc_is_netcdf(path)`, `nc_version(path)`, `nc_var_names(path)`, `nc_dim_names(path)`, `nc_dim_len(path, name)`, `nc_read_var_f64(path, name)`, `nc_read_var_int(path, name)`, `nc_read_var_str(path, name)`, `nc_read_df(path)`, `nc_write_df(path, df)`, `nc_read_f64_matrix(path, columns)`.
- **DataFrame mapping**: `nc_write_df` writes dimension `row` (fixed; unlimited/record when `nrow = 0`), an optional `strlen` dimension for text columns, 1-D `NC_INT`/`NC_DOUBLE` variables for canonical integer / F64 columns, and 2-D `NC_CHAR [row, strlen]` variables (NUL padded) for other columns. `nc_read_df` treats the unlimited dimension (or the first variable's first dimension) as the row dimension; 1-D variables become columns, 2-D `NC_CHAR` variables become trimmed string columns, and rank>=2 numeric variable `v` expands into columns `v_0`, `v_1`, .... Numeric cells use canonical shortest round-trip formatting (e.g. CSV `3` in an F64 column reads back as `3.0`).
- **Iris test flow**: `demo/NetCdfAxiom/NetCdfDemo.axproj` writes `demo/bezdekIris.csv` DataFrames as NetCDF, reloads them, and exports DataFrame metadata/column/algorithm APIs plus a synthetic selfcheck; `demo/VbNetCdfDemo/VbNetCdfDemo.vbproj` independently parses the generated CDF-1 layout, writes external CDF-1/CDF-2/record files for the AXIOM reader, and verifies that Stats t-tests and K-Means on the NetCDF-loaded DataFrame match the CSV path (`t=-10.52098626754912`, `p=8.985235037487043E-18`, K-Means inertia `78.85144142614598`, purity `0.8933333333333333`).
- **Build/run**:
  ```bash
  axc build bcl/src/NetCdf/NetCdf.axproj
  axc build demo/NetCdfAxiom/NetCdfDemo.axproj
  dotnet build demo/VbNetCdfDemo/VbNetCdfDemo.vbproj
  demo/VbNetCdfDemo/bin/Debug/net10.0/VbNetCdfDemo.exe
  ```

### 9.25 AXIOM BCL — Principal Component Analysis (tensor-based)
`bcl/src/Pca/Pca.axproj` (`Axiom.BCL.Pca`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides PCA built on `Axiom.BCL.Tensor`.

- **Covariance / eigensolver**: `pca_covariance_tensor(x)` returns the sample covariance `[d d]` (divisor `n-1`, or `1` for `n=1`); `pca_eigen_sym_tensor(a)` runs symmetric Jacobi rotations (40 sweeps) and returns `(eigenvalues descending [d], eigenvector rows [d d])`.
- **Fit / transform**: `pca_fit_tensor(x, k)` and flat `pca_fit(x_flat, n, d, k)` return `(scores [n k], loadings [k d], mean [d], explained_variance_ratio [k], eigenvalues [k])` with orthonormal loadings and `scores = (X - mean) * loadings^T`; `pca_transform_tensor(x, mean, loadings)` / flat `pca_transform` project new observations.
- **Iris test flow**: `demo/PcaTensorAxiom/PcaTensorDemo.axproj` reads `demo/bezdekIris.csv` via DataFrame/CSV and exports covariance/fit/transform APIs plus a synthetic selfcheck; `demo/VbPcaTensorDemo/VbPcaTensorDemo.vbproj` validates covariance against an independent computation, the Iris spectrum `4.228241706034862 / 0.24267074792863316 / 0.07820950004291868 / 0.02383509297345014`, orthonormal loadings, explained ratio `0.9776852063187949` for `k=2`, zero-mean unit-variance scores and transform consistency.
- **Build/run**:
  ```bash
  axc build bcl/src/Pca/Pca.axproj
  axc build demo/PcaTensorAxiom/PcaTensorDemo.axproj
  dotnet build demo/VbPcaTensorDemo/VbPcaTensorDemo.vbproj
  demo/VbPcaTensorDemo/bin/Debug/net10.0/VbPcaTensorDemo.exe
  ```

### 9.26 AXIOM BCL — Non-negative Matrix Factorization (tensor-based)
`bcl/src/Nmf/Nmf.axproj` (`Axiom.BCL.Nmf`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides Frobenius NMF built on `Axiom.BCL.Tensor`.

- **Model/objective**: minimize `0.5 * ||V - W H||_F^2` for `V [m n] >= 0`, `W [m k] >= 0`, `H [k n] >= 0` with Lee-Seung multiplicative updates `H <- H * (W^T V) / (W^T W H + eps)` and `W <- W * (V H^T) / (W H H^T + eps)`; deterministic LCG initialization scaled by `sqrt(mean(V)/k)`.
- **APIs**: `nmf_fit_tensor(v, k, max_iters, tol, seed)` and flat `nmf_fit(v_flat, m, n, k, max_iters, tol, seed)` return `(W, H, final_loss, iterations)` (`tol > 0` enables relative-improvement early stop); `nmf_loss_tensor`/`nmf_loss` and `nmf_reconstruct_tensor`/`nmf_reconstruct` expose the objective and `W H` product.
- **Iris test flow**: `demo/NmfAxiom/NmfDemo.axproj` reads `demo/bezdekIris.csv` via DataFrame/CSV and exports Iris/generic array fit and reconstruction APIs plus a synthetic selfcheck; `demo/VbNmfDemo/VbNmfDemo.vbproj` verifies non-negativity, determinism, loss/reconstruction identity against an independent computation, exact rank-2 recovery and loss decrease on Iris (`k=3, 100 iters` loss `4.577549444311769`).
- **Build/run**:
  ```bash
  axc build bcl/src/Nmf/Nmf.axproj
  axc build demo/NmfAxiom/NmfDemo.axproj
  dotnet build demo/VbNmfDemo/VbNmfDemo.vbproj
  demo/VbNmfDemo/bin/Debug/net10.0/VbNmfDemo.exe
  ```

### 9.27 AXIOM BCL — Linear / Polynomial Least-Squares Fitting (tensor-based)
`bcl/src/Linreg/Linreg.axproj` (`Axiom.BCL.Linreg`, `outputType: "staticLibrary"`, `references: ["../Tensor/Tensor.axproj"]`) provides linear and polynomial regression built on `Axiom.BCL.Tensor`.

- **Solver**: normal equations `(X^T X + ridge*I) beta = X^T y` solved by Gaussian elimination with partial pivoting; `r2 = 1 - SSE/SST` (1.0 when SST=0 and SSE=0) and `rmse = sqrt(SSE/n)`.
- **APIs**: `linreg_simple_fit`/`linreg_simple_predict`/`linreg_simple_fit_tensor` (simple `y = a + b x`); `linreg_lstsq`/`linreg_lstsq_tensor` for general design matrices; `linreg_fit`/`linreg_fit_tensor` with automatic intercept (`beta` length `p+1`, ridge leaves the intercept unpenalized) and `linreg_predict`/`linreg_predict_design` (+ tensor wrappers); `linreg_polyfit` (ascending coefficients `c0..c_degree`) and `linreg_polyval`.
- **Iris test flow**: `demo/LinregAxiom/LinregDemo.axproj` reads `demo/bezdekIris.csv` via DataFrame/CSV and exports simple/multiple regression plus generic array fit/predict/poly APIs and a synthetic selfcheck; `demo/VbLinregDemo/VbLinregDemo.vbproj` verifies exact linear/polynomial recovery, ridge regression against an independent normal-equation solver, and Iris simple (`a=6.526222550894483, b=-0.22336106112989995, r2=0.013822654141080637`) and multiple (`beta=[1.8559974929172862, 0.6508371593132873, 0.709131959136751, -0.5564826601670552], r2=0.8586117200663178`) regression parity.
- **Build/run**:
  ```bash
  axc build bcl/src/Linreg/Linreg.axproj
  axc build demo/LinregAxiom/LinregDemo.axproj
  dotnet build demo/VbLinregDemo/VbLinregDemo.vbproj
  demo/VbLinregDemo/bin/Debug/net10.0/VbLinregDemo.exe
  ```

### 9.28 AXIOM BCL — Image Codecs (BMP / PNG / JPEG)
`bcl/src/Image/Image.axproj` (`Axiom.BCL.Image`, `outputType: "staticLibrary"`) provides pure-AXIOM BMP, PNG and JPEG readers/writers. Images are the record `Image(width, height, pixels)` = (width, height, RGB8 row-major pixels); alpha is ignored and grayscale/palette inputs expand to RGB.

- **Format API**: `img_detect_format(path)` returns `0` unknown / `1` BMP / `2` PNG / `3` JPEG (see `img_format_*` helpers); `img_load(path)` / `img_save(path, img)` dispatch by signature or `.bmp/.png/.jpg/.jpeg` extension.
- **Image helpers**: `img_new`, `img_from_pixels`, `img_width`, `img_height`, `img_pixels`, `img_copy`, `img_get_pixel`, `img_set_pixel`, `img_fill`.
- **BMP**: reader supports BI_RGB 8-bit palette, 24-bit BGR and 32-bit BGRA (bottom-up/top-down); writer emits 24-bit BI_RGB bottom-up with 4-byte padded rows.
- **PNG**: reader supports non-interlaced 8/16-bit color types 0/2/3/4/6, filters 0..4, and DEFLATE stored/fixed/dynamic Huffman blocks (`image_zlib.axm`, with Adler32/CRC32); writer emits 8-bit RGB with filter 0 rows and stored zlib blocks.
- **JPEG**: baseline sequential SOF0 decoder supports 8-bit 1/3-component images, 4:4:4/4:2:2/4:2:0 with bilinear chroma upsampling and optional DRI restarts (progressive/arithmetic rejected); encoder writes 4:4:4 JFIF with Annex-K scaled quantization (quality 1..100) and standard Huffman tables.
- **Iris-style test flow**: `demo/ImageAxiom/ImageDemo.axproj` exports path/array APIs (`img_demo_selfcheck`, `img_demo_load`, `img_demo_save_format`, `img_demo_convert`, ...) and `demo/VbImageDemo/VbImageDemo.vbproj` decodes Pillow-generated fixtures in `demo/ImageAxiom/fixtures/`, validates BMP headers/pixels, PNG chunk CRCs/zlib stored block/Adler32, JPEG markers/dimensions and round-trip quality (66 checks).
- **Build/run**:
  ```bash
  axc build bcl/src/Image/Image.axproj
  axc build demo/ImageAxiom/ImageDemo.axproj
  dotnet build demo/VbImageDemo/VbImageDemo.vbproj
  demo/VbImageDemo/bin/Debug/net10.0/VbImageDemo.exe
  ```
