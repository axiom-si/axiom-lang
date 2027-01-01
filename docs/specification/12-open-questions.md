## 12. Open Questions
9. **`[@gradcheck]` / `[@property]` harness generation**: annotations are parsed and validated, but finite-difference and seeded property generators are not yet emitted by `axc verify`.
10. **Escalating structural warnings to errors**: `W2001` (tuple literal index), `W2005` (`panic`), `W2006` (foreign record buffer mutation) are warnings while remaining `.axm` sources are migrated; `W2003`/`W2004` stay warnings by design.
11. **`verify.json` dependency closure**: publishing `verify.json` beside every BCL `.lib` and rejecting stale/absent dependency verdicts is not yet integrated into `scripts/publish-bcl.ps1`.

### Original design questions
1. **Generic constraints**: currently `=`/`cmp` are built-in polymorphic; if custom comparisons are needed, a minimal `Eq`/`Ord` interface must be introduced.
2. **`Rat` performance**: division with large denominators is slow; a `--fast-rat` switch may be needed.
3. **Array views**: `slice` currently returns a copy; views would be more efficient in competitive programming.
4. **Parallelism**: currently fully serial; if needed, consider explicit `par_map` rather than implicit parallelism.
5. **Module system**: v1 is "one file per module + selective/star imports with collision errors" — adequate, but not very expressive.
6. **O(n log n) invariants for custom comparators**: `sort_by` relies on a strict weak order precondition that is not mechanically verified.
7. **Generic and recursive records**: `(record Name (t) ...)` and directly recursive record fields are currently rejected; supporting them needs monomorphization and cycle-safe derived `=`/`cmp` generation.
8. **Multi-constructor `data`**: the `data` syntax remains specified but is not lowered by the LLVM backend; records cover product-shaped data today.
