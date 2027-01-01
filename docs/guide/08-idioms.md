## 8. Idioms
（下列每条为独立片段，不是同一个程序；需要时按需补 `use`）
```lisp
; Read n numbers
(use io [read_int read_ints])
(let ((n (read_int)) (xs (read_ints))) ...)
; 1-D DP table
(use coll [vec])
(let ((dp (vec (+ n 1) 0)))
  (set! (at dp 0) 1)
  ...)
; 2-D DP table: must use for_collect to produce n【independent】rows
; ✗ (vec n (vec m 0)) — all n rows share the same inner Vec!
(use coll [vec range])                   ; for_collect is a form, not an import
(let ((dp (for_collect (_ (range 0 n)) (vec m 0))))
  (set! (at dp i j) 5))
; Summation
(use coll [fold])
(fold + 0 xs)
; First element satisfying a condition
(use coll [find])
(match (find even? xs)
  ((Some x) (println x))
  (None (println "none")))
; Scoped early exit with block / return_from (preferred over Ref flags or accumulator loops)
(block found
  (for (i (range 0 (len xs)))
    (when (= (at xs i) target)
      (return_from found i)))
  -1)
; Flat sequencing: replace nested let chains deeper than 4
(let ((a (step1 x))
      (rebind a (step2 a))
      (b (step3 a)))
  (do (println b) (+ a b)))
; Building a graph: (add_edge! g u v w), weight w : Int; dijkstra returns (Vec (Opt Int))
(use algo [graph add_edge! dijkstra])
(let ((g (graph n)))
  (add_edge! g u v 1)
  (dijkstra g s))
```
