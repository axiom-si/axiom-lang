## 2. Hard Rules — 10 Core + 4 v2 (check each one before writing code)
1. **Everything is a prefix call**: `(+ a (* b c))`. Never write `a + b * c`. No precedence, no associativity.
2. **Whitespace is meaningless**: structure is determined solely by parentheses; never express nesting through indentation.
3. **`defn` must be fully annotated**: `(defn f (x Int) (y Int) -> R body...)`; `->` cannot be omitted.
4. **Local bindings are immutable**: the only write operation is `(set! (at ...) v)`; reading a `Ref` is `(at r)`; mutating function names end with `!`.
5. **Syntax that does not exist**: `break`, `continue`, `return`, `case`, exceptions, `null`, infix operators, user macros.
6. **`match` and `cond` must be exhaustive**; branches guarded with `guard` do not count toward coverage.
7. **No implicit numeric conversion**: `Int` and `F64` cannot be mixed; integer division uses `div`/`mod`, and `/` is exact division.
8. **`at` traps, `get` returns `Opt`**: out-of-bounds, missing key, and division by zero are all deterministic traps (see Section 7 for every other trap condition).
9. **Output must be a pure function of input**: containers are ordered, sorting is stable, output uses canonical form, and random numbers use the fixed seeded algorithm.
10. **Do not invent standard library functions**: use only the names and signatures listed in Section 7.

11. **Records before tuples**: a value with three or more fields that is read more than once is a `record` with named fields; literal indexing `(at t 2)` into a 3+-tuple emits `W2001` — positions are silent traps. Construct records by name: `(Point :x 1 :y 2)` (order-free).
12. **Do not mutate a referenced library's record field buffer**: `(set! (at (.values t) i) v)` on a tensor from another project emits `W2006`; call the library's mutation API instead (`tensor_f64_set!` / `tensor_f64_acc!`).
13. **Failure is data**: expected failures return `(Res T E)` and callers use `match`; violated preconditions use coded `(trap E2017 "message" details...)` — free-text `panic` is deprecated (`W2005`).
14. **Flat where mathematics is deep**: nested `let` chains deeper than 4 emit `W2004`; use a single `let` with `(rebind name value)` or `(do e1 e2 ... eLast)` for sequencing. Scoped early exit uses `(block label ... (return_from label value))` — `return_from` cannot cross a `loop` or function boundary.
