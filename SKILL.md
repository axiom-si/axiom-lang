# AXIOM Language Skill Document

```markdown
---
name: axiom-lang
description: >
  Use this skill when the user asks to write, modify, review, or explain AXIOM (.axm) code,
  or asks to implement an AXIOM lexer/compiler. AXIOM is a statically typed S-expression
  algorithmic language designed for LLM Agents: no infix operators, whitespace-insensitive,
  arbitrary-precision Int, exact rational Rat, enforced match exhaustiveness, ordered
  Map/Set, no shadowing, named immutable `record` types with `.field` access and derived equality/order, fully specified standard library, reproducible program output,
  v2 flat sequencing (`do`, `block`/`return_from`, `rebind`), coded failure (`trap E####`), named record construction and self-verification (`axc verify`),
  and .NET-like custom annotations `[@name "content"]` for symbol metadata and DebugAudit testing.
---
```

The full agent guide is split by chapter into modular documents under [`docs/guide/`](docs/guide/README.md).

## v2 language forms (implemented)
AXIOM v2 adds flat sequencing, scoped early exit, coded failure and self-verification:
- `(do e1 ... eLast)` — sequential evaluation; all but the last must be `Unit`; returns the last value.
- `(rebind name value)` — replace an earlier binding within the same `let` (no type change).
- `(block label body...)` + `(return_from label value)` — scoped early exit; cannot cross a `loop` or function boundary.
- `(trap E2017 "message" detail...)` — coded deterministic termination; `panic` is deprecated (`W2005`).
- `(Rec :field v ...)` — order-free named record construction; all fields required.
- `[@invariant "expr"]` / `[@shape "x [n d]"]` / `[@pure]` — self-verification annotations checked by `axc verify`.

## Custom Annotations (quick reference)
- `[@name "optional content data"]` is **symbol metadata**, not a comment. Stack annotations immediately before `defn`, `def`, `record`, `data`, `use`, `module`, a parameter, a `let`/`loop` binding or a record/data field; canonical formatting (`axc --fmt`) preserves them verbatim.
- `axc --annotations <file.axm>` writes a JSON manifest of every annotation; `.axproj` builds also produce `<outputName>.annotations.json`.
- Five compiler-active annotations mirror the .NET attributes documented in `G:\GCModeller\...\Debugger\readme.md`: `[@conditional "DEBUG"]` (elides direct calls and argument evaluation unless `--define DEBUG` is given; only for `-> Unit` `defn`), `[@caller_arg "p"]`, `[@caller_file]`, `[@caller_line]`, `[@caller_member]` (compiler fills omitted trailing `Str`/`Int` parameters at the call site with expression text, file path, line, enclosing function name).
- Use `axc audit <file.axm|file.axproj>` with `[@test "title"]` for DebugAudit-driven tests; see [`bcl/skill/debug-audit.md`](bcl/skill/debug-audit.md).
- Use `axc verify <file.axm|file.axproj> [--report verify.json]` to validate `[@invariant]`/`[@shape]`/`[@pure]` annotations, instrument runtime checks, run audit tests and emit a SHA-256-bound `verify.json`. `axc explain E2013` lists registered trap codes; `W2001`/`W2003`/`W2004`/`W2005`/`W2006` are structural diagnostics.
- CLI v2 architecture: `[@cli "Tool" "desc"]` on `(module ...)`, `[@export_api "/cmd"]`, `[@description]`, `[@usage]`, `[@example]`, `[@note]` on command `defn`s, `[@argument "--token" "doc" [default]]` / `[@parameter "--alias"]` on v2 typed parameters and `[@execute_empty]`/`[@execute_file]`/`[@execute_not_found]`/`[@execute_query]` hooks; compile with `axc cli <file.axm|file.axproj>`. See [`bcl/skill/command-line.md`](bcl/skill/command-line.md).
See also [`docs/README.md`](docs/README.md) for the full documentation index and [`docs/specification/`](docs/specification/README.md) for the language design specification.

## Guide Chapters

| Document | Chapter |
|---|---|
| [introduction.md](docs/guide/introduction.md) | Title and introduction |
| [00-when-to-activate.md](docs/guide/00-when-to-activate.md) | 0. When to Activate / Not Activate |
| [01-design-motivation.md](docs/guide/01-design-motivation.md) | 1. Design Motivation |
| [02-ten-hard-rules.md](docs/guide/02-ten-hard-rules.md) | 2. Ten Hard Rules |
| [03-lexical-rules.md](docs/guide/03-lexical-rules.md) | 3. Lexical Rules |
| [04-type-system.md](docs/guide/04-type-system.md) | 4. Type System |
| [05-syntax-templates.md](docs/guide/05-syntax-templates.md) | 5. Syntax Templates |
| [06-numeric-semantics.md](docs/guide/06-numeric-semantics.md) | 6. Numeric Semantics |
| [07-standard-library.md](docs/guide/07-standard-library.md) | 7. Standard Library Quick Reference |
| [08-idioms.md](docs/guide/08-idioms.md) | 8. Idioms |
| [09-common-mistakes.md](docs/guide/09-common-mistakes.md) | 9. Common Mistakes -> Correct Form |
| [10-pre-output-checklist.md](docs/guide/10-pre-output-checklist.md) | 10. Pre-Output Self-Check List |
| [11-complete-examples.md](docs/guide/11-complete-examples.md) | 11. Complete Examples |
| [12-toolchain-diagnostics.md](docs/guide/12-toolchain-diagnostics.md) | 12. Toolchain, Diagnostics, and Implementation Notes |

## Related project files

- [`docs/README.md`](docs/README.md) — complete documentation index
- [`README.md`](README.md) — design specification index
- [`bcl/`](bcl) — AXIOM-only BCL static library projects (CSV, DataFrame, Stats, Tensor, Cuda, KMeans, FuzzyCmeans, Dbscan, Hclust, Tsne, Umap, NetCdf, Pca, Nmf, Linreg, Ridge, Lasso, Logistic, Svm, RandomForest, Xgboost, Shap, Image, MLP, CNN, GNN, SNN, LNN, Transformer, BERT, T5, NLP, Json, DebugAudit, Xml, Html, Yaml, CommandLine, Svg, Graphics, Rk45, Cvode)
- [`bcl/skill/debug-audit.md`](bcl/skill/debug-audit.md) — DebugAudit testing skill (`[@test]`, `axc audit`, captures, assertions, JSON reports)
- [`bcl/skill/command-line.md`](bcl/skill/command-line.md) — scibasic CLI v2 framework skill (`[@cli]`/`[@export_api]`/`[@argument]`, `axc cli`, hooks, help, C/C++ interop)
- [`scripts/publish-bcl.ps1`](scripts/publish-bcl.ps1) — rebuild BCL static libraries and publish C/C++ headers to `dist/include` and `.lib` archives to `dist/lib`
- [`demo/`](demo) — PCA, MLP and SIMD demo projects
- [`test/`](test) — test fixtures and `run-tests.ps1`
