# Palomar submission: odd Giuga sequence, Brenton–Hill n₀ = 2, Giuga Problems 7 and 8

- `Challenge.lean`: the four statements, with `sorry`.
- `Solution.lean`: a self-contained proof (the library from github.com/duggiephresh/unit-fraction-solutions, concatenated). Standard axioms only, with no `native_decide` and no `sorry`.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata.

Build: `lake exe cache get && lake build` (Lean 4 v4.36.0, Mathlib v4.36.0).

Submission form: https://submit.palomar-registry.org/

Companion entry: [PALOMAR-2026-11-26-000045](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-26-000045), covering coprime Erdős #307 and odd Znám.

Written with AI agents (Claude, Anthropic) under human direction; see `formalization.yaml`.
