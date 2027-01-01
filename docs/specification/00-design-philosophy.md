## 0. Design Philosophy
When humans write code, what they need most is *readability*; when an LLM writes code, what it needs most is **predictability** — given a piece of source code, the model must be able to determine global semantics from local information. Human failure modes (misspelled variables, forgotten operator precedence, misaligned indentation) occur in LLMs as well, and LLMs cannot "look at the screen" to spot them.
Therefore, every rule in AXIOM corresponds to a specific LLM failure mode:
| Common LLM failure mode | AXIOM's countermeasure |
|---|---|
| Whitespace/indentation sensitivity (Python) | **Whitespace is completely insignificant**; blocks are delimited by parentheses |
| Getting operator precedence or associativity wrong | **No infix operators**; operators are functions: `(+ a (* b c))` |
| Null pointers / uninitialized values | No `null`; `Opt T` is explicit; all bindings must be initialized |
| Precision loss from implicit conversion | **No implicit conversions** except overloaded numeric literals; `Int → F64` must be explicit |
| Missing a branch | `match` enforces **exhaustiveness checking**; `cond` requires `else` |
| Local variables shadowing global variables | **No shadowing at all**: local bindings, module-level bindings, imports and the prelude share one name space (compile error on collision) |
| Unpredictable iteration order → irreproducible results | `Map`/`Set` iterate **in key order**; sorting is stable; random numbers use a fixed, explicitly seeded algorithm |
| Integer overflow / undefined division by zero | `Int` is unbounded; fixed-width integers **check for overflow** by default; `div`/`mod` follow Euclidean semantics |
| Floating-point comparison errors | `F64` has explicit IEEE 754 semantics; `=` is always false for NaN; `total_cmp` is provided |
| Macros / metaprogramming make source diverge from execution | **No user macros**; the core forms are the entire syntax |
| Ambiguous standard library / boundary behavior | Every exported function has a **type signature and boundary semantics** (Section 7); canonical output form is specified (Section 5.6) |
| Error messages that cannot be auto-repaired | Diagnostics are emitted as **JSON** with stable error codes and repair hints |

In one sentence: **AXIOM's source code is its AST.** The language has roughly twenty core forms and no ambiguities — no precedence table, no indentation rule and no overload resolution — so the compiler never has to guess. (The earlier "200-line parser" claim referred only to the core-form reader; the shipped `src/Axiom/AST` is an 888-line lexer and ~1,300-line parser with error recovery.)

### 0.1 Evidence from 23,000 lines of agent-written AXIOM
| Observed in shipped `.axm` sources | Consequence | v2 answer |
|---|---|---|
| 808 `defn` nest deeper than 20 parentheses; 453 deeper than 40; `cvode_solve` has 65 `let` | mathematics becomes a pyramid; closing-paren cost in tokens, poor edit locality | `do`, `block`/`return_from`, `rebind`, `W2003`/`W2004` |
| No shadowing pushes names into suffixes (`n1`, `qc2`, `dW_DKV2`) | naming convention encodes scope | `(rebind name value)` inside one `let` |
| 1,112 literal `(at x k)` sites; 9-tuple model with magic indices | silent positional traps | records before tuples, `(Rec :f v ...)`, `W2001` |
| `.values` read-modify-write in BPTT | aliasing returns through a record field | `W2006`, `tensor_*_set!`/`tensor_*_acc!` |
| 1,056 free-text `panic` calls | errors are not coded or repairable | `(trap E#### ...)`, `W2005` |
| 737 `recur` accumulator loops | no scoped early exit | `block`/`return_from` |

v1 removed the **ambiguity-class** failures; v2 additionally targets the **structure-class** failures that appear once an agent writes real mathematics.
