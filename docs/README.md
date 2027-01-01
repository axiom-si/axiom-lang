# AXIOM Documentation

The project documentation is split by chapter into two collections:

| Collection | Entry point | Description |
|---|---|---|
| Language design specification | [specification/README.md](specification/README.md) | Complete AXIOM v2 design specification (language overview, syntax, type system, semantics, standard library, toolchain, self-verification, roadmap). |
| Agent user guide / skill document | [guide/README.md](guide/README.md) | Practical AXIOM learning and operations manual for LLM agents (rules, templates, standard-library quick reference, idioms, examples, backend notes). |

Related project files:
- [README.md](../README.md) — top-level repository index.
- [SKILL.md](../SKILL.md) — skill metadata and guide index.
- [bcl/](../bcl) — AXIOM-only BCL static library projects (CSV, DataFrame, Stats, TensorFlow-like FP64/FP32/FP16 Tensor, tensor-based K-Means, Fuzzy C-Means, DBSCAN, hierarchical clustering, t-SNE, UMAP, NetCDF I/O, PCA, NMF, linear fitting, BMP/PNG/JPEG image codecs and MLP libraries, plus neural/NLP/document/CLI BCL modules under [bcl/src](../bcl/src)).
- [demo/](../demo) — PCA, MLP and SIMD demo projects.
- [test/](../test) — test fixtures and `run-tests.ps1`.
- [scripts/](../scripts) — build/release scripts (`publish-bcl.ps1` rebuilds BCL static libraries and publishes headers to `dist/include` and libraries to `dist/lib`).
