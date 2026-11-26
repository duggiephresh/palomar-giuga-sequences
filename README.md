# Palomar submission: odd Giuga sequence, Brenton–Hill n₀ = 2, Giuga Problems 7 and 8

- `Challenge.lean`: the four statements, with `sorry`.
- `Solution.lean`: a self-contained proof (the library from github.com/duggiephresh/unit-fraction-solutions, concatenated). Standard axioms only, with no `native_decide` and no `sorry`.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata.

Build: `lake exe cache get && lake build` (Lean 4 v4.36.0, Mathlib v4.36.0).

Submission form: https://submit.palomar-registry.org/

Companion entry: [PALOMAR-2026-11-26-000045](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-26-000045), covering coprime Erdős #307 and odd Znám.

**How this was produced.** The results, the search programs and this Lean formalization were produced by AI agents (Claude, Anthropic) in a project run by Doug Phillips. He set the goals, directed the work and is responsible for this entry, but he did not independently verify the mathematics. Palomar lists only humans as authors, following the Leiden Declaration; the AI's contribution is recorded in `formalization.yaml` (`automation`). Correctness of the stated theorems rests on Lean kernel checks, re-verified by Palomar. No human mathematician has yet reviewed the work, and expert review is welcome.
