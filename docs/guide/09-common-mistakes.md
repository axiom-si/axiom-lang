## 9. Common Mistakes → Correct Form
| ✗ Wrong | ✓ Correct | Reason |
|---|---|---|
| `a + b * c` | `(+ a (* b c))` | No infix |
| `(defn f (x) ...)` | `(defn f (x Int) -> Int ...)` | Annotation + `->` required |
| `(defn f x Int ...)` | `(defn f (x Int) -> Int ...)` | Parameters are `(name type)` |
| `(+ 1.0 1)` | `(+ 1.0 1.0)` | No implicit Int→F64 |
| `(/ 7 2)` as integer division | `(div 7 2)` | `/` is exact → Rat |
| `(at m k)` when the key may be missing | `(get m k)` → `Opt` | `at` traps on missing key |
| `(case x ...)` | `(match x ...)` | No `case` |
| `break` / `continue` | `find`/`loop`/`Ref` flag | Do not exist |
| `(set! x 5)` | `(set! (at r) 5)` with `r` a `Ref` | `let` is immutable |
| `(set! i (+ i 1))` on a `Ref` | `(set! (at i) (+ (at i) 1))` | `set!` needs a `(at ...)` place; Ref read is `(at i)` |
| `((when (Some n) (> n 0)) n)` | `((guard (Some n) (> n 0)) n)` | `guard` is the pattern-guard keyword; `when` is conditional only |
| `(map 1 2)` building a Map | `{1 "a" 2 "b"}` | Map constructor removed; `map` is higher-order |
| `(find d x)` / `(union d a b)` for DSU | `(dsu_find d x)` / `(dsu_union d a b)` | Avoids collision with `coll::find` |
| `(add_edge! g u v)` | `(add_edge! g u v 1)` | `add_edge!` takes 4 args including weight |
| `(vec n (vec m 0))` | `(for_collect (_ (range 0 n)) (vec m 0))` | Alias sharing |
| `(if c a)` | `(if c a b)` or `(when c a)` | `if` must be ternary |
| `match` with only a `(Some n)` branch | Add `(None ...)` | Exhaustiveness check |
| Local variable named the same as a module/prelude binding | Rename | Compile error (no shadowing) |
| `(set! v (sort! v))` | `(sort! v)` | `!` functions return Unit |
| Continuing to use `v` after `(sort v)` | `(let ((w (sort v))) ...)` | `sort` returns a new sequence |
| Initializing `Vec Int` with `inf` | Large-integer sentinel `(def big Int 1000000000000000000)` | `inf` is F64 |
| `(use coll vec)` | `(use coll [vec])` | Square-bracket import form is canonical |
| `(use coll [at])` | `(use coll [vec])` | `at` is a core form, never imported |
| `(use io [])` omitted before `println` | `(use io [println])` | IO functions are in the `io` module |
| `(read_line)` treated as `Str` | Handle `(Opt Str)` | `read_line` returns `None` at EOF |
| `(pop! v)` treated as element | Handle `(Opt T)` | `pop!` returns `Opt T` (None if empty) |
| `(range cap w -1)` excluding `w` in knapsack | `(range cap (- w 1) -1)` | Descending `range` excludes its end; include `w` explicitly |
| `(at m 3)` on a 9-tuple model | `(record Model () ...)` + `(.d_model m)` | `W2001`: positional magic indices are silent traps |
| `(Point 1 :y 2)` (mix positional + named) | `(Point :x 1 :y 2)` | `P0104`: named construction must be all-named |
| `(set! (at (.values t) i) v)` on a BCL tensor | `(tensor_f64_set! t [i] v)` / `(tensor_f64_acc! t [i] d)` | `W2006`: foreign record buffer is read-only |
| `(panic "shape mismatch")` | `(trap E2013 "shape mismatch" (tensor_f64_shape x))` or `(Res T E)` | `W2005`: free-text errors are not repairable |
| Six nested `let`s / `dW_DKV2` suffixes | flat `let` + `(rebind dW_dkv ...)` / `do` / `block` | `W2004`/`W2003`: pyramids and suffix naming hide scope |
| `loop/recur` accumulator just to find the first match | `(block found (for ...) (return_from found i) -1)` | `return_from` gives scoped early exit |
