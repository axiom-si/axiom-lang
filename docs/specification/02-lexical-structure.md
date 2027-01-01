## 2. Lexical Structure
Source files are UTF-8, but the **syntax uses only ASCII**; non-ASCII characters are permitted only inside strings, character literals, and comments.
### 2.1 Whitespace and Comments
- Whitespace (spaces, tabs, LF, CR) is **completely insignificant**.
- Line comments: `;` to end of line.
- Block comments: `#| ... |#`, non-nesting.
- **Custom annotations** are *not* comments: `[@name "optional content data"]` is a real syntax form that produces symbol metadata in the AST and compiler manifest (Section 2.5).
### 2.2 Identifiers (Three Non-Conflicting Namespaces)
| Category | Rule | Purpose | Examples |
|---|---|---|---|
| Value identifiers | `[a-z_][a-zA-Z0-9_']*!?` | Functions, variables | `x`, `push!`, `read_int` |
| Types / constructors | `[A-Z][a-zA-Z0-9_']*` | Types, ADT constructors | `Int`, `Vec`, `Some` |
| Symbolic identifiers | `[!$%&*+\-./<=>?^|~]+` | Operator functions | `+`, `<=`, `*` |
| Annotation names | `@[a-zA-Z_][a-zA-Z0-9_']*` | First element of `[@name ...]` | `[@test "case"]` |
| Field accessors | `.[a-zA-Z_][a-zA-Z0-9_']*` | Record field access | `.x`, `.lhs` |
| Qualified names | `ident::ident` | Module qualification | `algo::dijkstra` |
| Named argument keys | `:[a-z_][a-zA-Z0-9_']*` | Named record construction | `(Point :x 1 :y 2)` |

+ **Convention**: lowercase = value, uppercase = type/constructor, lowercase type variables = type parameters. This rule lets the compiler distinguish "type" from "value" without consulting a symbol table.
+ **Note on `-`**: `-` is not allowed in value identifiers, so `for-collect` must be written as `for_collect`. `-` by itself is a symbolic identifier (the function `-`). When `-` is immediately followed by a digit and begins a token (the preceding character is absent or is whitespace / `(` / `[` / `{` / another non-identifier delimiter), it starts a **negative numeric literal**: `-1`, `-1.5`, `-1e-3`, `-0xFF`. Thus `(- x 1)` is a call to `-`, `(-1)` is the literal `-1`, and `(- -1)` is unary minus applied to `-1`.

### 2.3 Literals
| Category | Syntax | Notes |
|---|---|---|
| Integer | `123`, `1_000`, `0xFF`, `0b1010`, `0o17` | Underscore separators are ignored |
| Decimal | `1.5`, `1e9`, `1.5e-3` | Defaults to `F64` |
| Negative | `-1`, `-1.5`, `-1e-3`, `-0xFF` | Optional `-` directly before a numeric literal at token start |
| Fixed-width suffix | `1i8 1i16 1i32 1i64 1u8 1u16 1u32 1u64` | Forces the type; value must fit in the type (compile error otherwise) |
| Float suffix | `1.0f32 1.0f64` | Forces the type |
| Boolean | `true` `false` | |
| Character | `#\a`, `#\newline`, `#\tab`, `#\space`, `#\u{1F600}` | Unicode scalar value |
| String | `"..."`, escapes `\n \t \r \" \\ \0 \u{...}` | Immutable UTF-8 |
| Unit | `()` | The sole value of type `Unit` |

**Numeric literals are overloaded** (this is the only implicit polymorphism permitted): integer/decimal literals may stand for any of `Int`/`I64`/`F64`/`Rat` before constraint solving; if ultimately unconstrained, **integer literals default to `Int`, and decimal literals default to `F64`**.

### 2.4 Reserved Words

```
def defn data record use module if when guard let fn loop recur for for_collect while match and or set! cond else _ as at -> do block return_from trap true false
```

`_` is the wildcard, `at` is the sole indexing/access form, `->` is used only for types and signatures, and `guard` is the sole pattern-guard form (so `when` is never ambiguous). Reserved words cannot be used as identifiers.

### 2.5 Custom Annotations (`[@name ...]`)
Custom annotations are modeled on .NET custom attributes and R# function annotations (`[@app "rawdata"]`). They are written as square-bracket forms whose first element is `@name`, followed by optional content data (strings, numbers, booleans, identifiers or nested lists). Multiple annotations may be stacked before the same symbol. `@` is **not** a symbolic-identifier character; it is reserved exclusively for `@name` inside annotation forms (`L0010` otherwise).

```lisp
[@test "addition identity"]
[@tag "algebra" "fast"]
(defn add_id_test -> Bool (= (+ 1 2) 3) true)

(defn audit_test
  (flag Bool) ([@caller_arg "flag"] expr Str) ([@caller_file] sourceFile Str)
  ([@caller_line] line Int) ([@caller_member] member Str) -> Bool
  flag)
```
Annotations may be attached to `defn`, parameter, `def` (module variable), `let`/`loop` binding (local variable), `fn` parameter, `record` type, constructor, field, `module` and `use` forms. An annotation in an expression position or with no following symbol is `P0109` (canonical formatting preserves them verbatim).
**Compile-time annotation attributes** (mirroring the five .NET attributes used by `DebugAudit.vb`):

| Annotation | Target | Compiler behavior |
|---|---|---|
| `[@conditional "SYM"]` | `defn` returning `Unit` (`P0110` otherwise) | When `SYM` is not defined via `axc --define SYM`, every direct call site is removed **including argument evaluation**; the `defn` itself remains callable. Equivalent to `<Conditional("DEBUG")>` on a `Sub`. |
| `[@caller_arg "p"]` | trailing `Str` parameter | Injects the source text of the argument passed to parameter `p` at the call site, defaulting to `"<unknown>"`. Equivalent to `<CallerArgumentExpression>`. |
| `[@caller_file]` | trailing `Str` parameter | Injects the call-site source file path (or `"<unknown>"`). Equivalent to `<CallerFilePath>`. |
| `[@caller_line]` | trailing `Int` parameter | Injects the call-site 1-based line number (or `-1`). Equivalent to `<CallerLineNumber>`. |
| `[@caller_member]` | trailing `Str` parameter | Injects the name of the enclosing `defn` (or `"<top-level>"`). Equivalent to `<CallerMemberName>`. |

The four caller-info annotations must occupy trailing parameters; when a direct call supplies fewer arguments than the declared parameter count, the compiler fills the omitted trailing arguments with literals computed at the call site. Explicit arguments are never overwritten.

### 2.6 Self-Verification Annotations (v2)
These annotations are validated by `AnnotationVerifier` (`T2005` on malformed claims) and checked by `axc verify`:

| Annotation | Target | Meaning |
|---|---|---|
| `[@invariant "expr"]` | `defn` or parameter | `expr` is a `Bool` expression over the parameters (or `result` at defn level). Instrumented into `(when (not expr) (trap E2014 ...))` on entry / return. |
| `[@shape "x [n d]" ...]` | `defn` | Shape contract on `F64Tensor`/`F32Tensor`/`F16Tensor` parameters; dims may be integer literals, `_` wildcards or symbolic names shared between parameters. Instrumented into `(trap E2013 ...)` checks. |
| `[@pure]` | `defn` | Static effect analysis: no `set!`, `!` calls, `IO`, `panic`/`trap` or calls to impure functions. Violations are reported by `axc verify`. |
| `[@gradcheck "loss_fn" tol]` | `defn` | Declares an analytic gradient to be checked against finite differences (syntax/target validated; no runtime harness yet). |
| `[@property "expr"]` | `defn` | Declares a property claim (syntax/target validated; no generator harness yet). |
