## 3. Syntax (EBNF)
```ebnf
program ::= form*
form ::= annotation* def | expr
annotation ::= "[" "@" ident literal* "]"                ; just before a symbol; content values may also be nested lists
def ::= "(" "defn" ident param* "->" type expr+ ")"     ; parameters must be annotated; zero params allowed
      | "(" "def" ident type expr ")"
      | "(" "data" Uident "(" ident* ")" ctor* ")"       ; type variable list is mandatory
      | "(" "record" Uident "(" ident* ")" recordField+ ")" ; single-constructor named record
      | "(" "use" modid ( "[" ident* "]" | "*" ) ")"     ; canonical import form
      | "(" "module" modid form* ")"                     ; module declaration (formerly `mod`)
param ::= "(" annotation* ident type ")"                 ; defn: annotation required
fparam ::= ident | "(" ident type ")"                    ; fn: annotation optional
ctor ::= Uident | "(" Uident field* ")"
field ::= annotation* (type | "(" annotation* ident type ")") ; named fields generate a .name accessor
recordField ::= annotation* "(" ident type ")"           ; record fields are always named
type ::= Uident                                          ; Int / user types
      | "(" ")"                                          ; Unit
      | "(" "->" type* type ")"                          ; function type, last one is return type; (-> R) is zero-arg
      | "(" "Tuple" type* ")"
      | "(" Uident type* ")"                             ; (Vec Int) (Map K V) (Opt T)
      | ident                                            ; type variable (lowercase)
literal ::= number | string | char | "true" | "false" | "()"
expr ::= literal | ident | qualid
      | "()" | "(" expr named_arg* ")"                   ; call; named args (:field expr) are record construction
      | "(" "do" expr+ ")"                               ; sequencing; all but last must be Unit
      | "(" "block" ident expr+ ")"                      ; scoped early-exit target
      | "(" "return_from" ident expr ")"                 ; cannot cross a loop or function boundary
      | "(" "trap" CODE expr+ ")"                        ; CODE is a registered diagnostic code such as E2013
      | "(" "at" expr+ ")"                               ; indexing/access expression (Ref read with one arg)
      | "(" "if" expr expr expr ")"
      | "(" "when" expr expr+ ")"                        ; returns Unit
      | "(" "let" "(" binding* ")" expr+ ")"           ; (rebind name expr) replaces an earlier binding
      | "(" "fn" "(" fparam* ")" ("->" type)? expr+ ")"
      | "(" "loop" "(" binding* ")" expr+ ")"
      | "(" "recur" expr* ")"                            ; only in tail position of loop (see 5.1)
      | "(" "for" "(" pattern expr ")" expr+ ")"         ; returns Unit
      | "(" "for_collect" "(" pattern expr ")" expr ")"  ; returns Vec
      | "(" "while" expr expr+ ")"
      | "(" "match" expr clause+ ")"
      | "(" "and" expr* ")"
      | "(" "or" expr* ")"
      | "(" "set!" place expr ")"
      | "(" "cond" ("(" expr expr ")")* "(" "else" expr ")" ")"
      | "[" expr* "]"                                    ; Vec literal
      | "{" expr* "}"                                    ; Map literal (keys and values alternate)
      | "#{" expr* "}"                                   ; Set literal
binding ::= "(" annotation* ident expr ")" | "(" annotation* ident type expr ")"
         | "(" annotation* "rebind" ident expr ")" | "(" annotation* "rebind" ident type expr ")"
named_arg ::= ":" ident expr
clause ::= "(" pattern expr+ ")"
pattern ::= "_" | ident | literal
         | Uident                                        ; nullary constructor pattern (e.g. None, Nil)
         | "(" Uident pattern* ")"                       ; constructor pattern
         | "(" pattern+ ")"                              ; tuple pattern (first element not uppercase)
         | "(" "as" ident pattern ")"                    ; binding alias
         | "(" "guard" pattern expr ")"                  ; guarded pattern (does not count toward coverage)
place ::= "(" "at" expr+ ")"                             ; the only assignable place
```
**Unambiguity**: the three keyword forms of `pattern` begin with reserved words, so they are naturally distinguished from tuple patterns; in `type`, uppercase means constructor and lowercase means type variable; the parameter list of `defn` is explicitly terminated by `->`. After token classification the grammar is LL(1). For implementation, it is recommended to first use a generic S-expression reader and then perform a "dispatch by head" syntax reduction pass.
**Record static constraints**:
- `(record Name () (field Type) ...)` requires a parenthesized type parameter list (currently must be empty in the LLVM backend; generic records are rejected as `G0001`).
- At least one field is required; every record field must be named and written `(fieldName Type)`; field names are unique within the record and use lowercase identifiers.
- Record types are nominal: `(Point ...)` values are only compatible with `Point`.
- Construction is positional `(Point x y)` or by name `(Point :y 2 :x 1)` (order-free; all fields required; mixing positional and named arguments is `P0104`). Field access is `(.field r)` with exactly one argument, and `(.field r)` fails to compile if the record has no such field.
- Record fields are immutable; `(set! ...)` cannot write into a record. Record fields cannot form a cycle (directly or through containers/other records).
- Record patterns `((Point a b) ...)` destructure fields in declaration order; a record pattern is refutable only when one of its subpatterns is refutable.
- Record types declared in referenced static libraries are visible transitively to referencing projects; duplicate record names across referenced libraries are an error.

**Additional static constraints**:
- The `pattern` of `for`/`for_collect` must be irrefutable (a variable, `_`, tuple pattern of irrefutable patterns, or `as` pattern of an irrefutable pattern); constructor and literal patterns are compile errors.
- `match` clauses must cover all values of the scrutinee type (Section 5.5); `guard` clauses do not contribute to coverage.
- `recur` may only appear in a tail position of its directly enclosing `loop` (Section 5.1).
- Annotations (`[@name ...]`) may only prefix symbol declarations; an annotation with no target or an annotation in expression position is `P0109`. The five compiler-active annotations and their `--define` semantics are specified in Section 2.5; self-verification annotations are in 2.6.
- Structurally non-fatal diagnostics: `W2001` literal index into a 3+-tuple, `W2003` defn >80 lines or nesting depth >24, `W2004` nested `let` chain deeper than 4, `W2005` deprecated `panic`, `W2006` writing a buffer reached through a referenced library record field (`(.values t)`).
