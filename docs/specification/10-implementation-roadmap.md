## 10. Compiler Implementation Roadmap
### 10.0 v2 Status (implemented)
| Item | Status | Notes |
|---|---|---|
| `do`, `block`/`return_from`, `rebind` | Implemented | `return_from` cannot cross a `loop` or function boundary |
| Coded `trap E####` + registered code catalog | Implemented | `panic` deprecated (`W2005`); all 1,076 shipped `panic` sites migrated |
| Named record construction `(Rec :field v ...)` | Implemented | Order-free; all fields required; `W2001` for literal indices into 3+-tuples |
| Cross-project record buffer write check | Implemented | `W2006`; `tensor_{f64,f32,f16}_set!`/`_acc!` added to BCL Tensor |
| `AnnotationVerifier` (`T2005`) + `PurityAnalysis` + `axc verify` | Implemented | Instrumented `[@invariant]`/`[@shape]` runtime checks + SHA-256 `verify.json` |
| `[@gradcheck]` / `[@property]` runtime harnesses | Pending | Syntax/target validated; finite-difference and property generators not yet emitted |
| Differential numeric oracle | Implemented | `tools/oracle-diff.py --groups all` (euclid/fixed/bignum/rat/arithmetic) |
| Stage | Content | Deliverable |
|---|---|---|
| **M0** | Lexer + generic S-expression reader + canonical printer | Round-trip tests pass |
| **M1** | Syntax reduction (S-Expr → AST) | Complete AST + error codes |
| **M2** | Type checker (bidirectional + HM + literal overloading + value restriction + name/shadowing checks + exhaustiveness) | Typed AST |
| **M2.5** | Named records (`record`) lowered to heap tuple layout; scalar-only records exported as C structs | Records usable in LLVM backend and BCL |
| **M3** | Tree-walking interpreter | Can run all examples |
| **M4** | Standard library (bignum via GMP or self-implemented; ordered containers via B-Trees; all signatures/boundaries of Section 7) | Algorithm problems solvable |
| **M5** | C backend (or bytecode VM) + optimization | Usable performance |
| **M6** | `--safe` analysis, diagnostic polish, documentation | 1.0 |
### Implementation Notes
1. **Value representation**: `Int` is a bignum; tagged pointers plus a small-integer fast path are recommended; the first version may simply use an `enum Value` union — simplicity first.
2. **`loop/recur`**: compiled to loops, consuming no stack; ordinary recursion retains the call stack with depth checking.
3. **Testing strategy**:
   - Lexing/parsing: round-trip (parse → print → parse → identical AST).
   - Type/name checks: compile-time tests for shadowing, exhaustive matching, value restriction, and all static constraints in Section 3.
   - Numeric semantics: **differential testing** against Python's `fractions` / `sympy`; boundary tests for every conversion and trap table row.
   - Standard library: per-function conformance tests generated from the Section 7 tables (including exact trap conditions and canonical output form).
   - Property testing: `div`/`mod` identities, `Rat` reduction, sort stability, `Map` ordering, `rng` reproducibility vectors.
