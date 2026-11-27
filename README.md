# Giuga sequences: an odd example, value 2, and the Brenton–Hill equation (Lean 4)

Machine-checked answers to three open questions about **Giuga sequences**, and to one about a closely related
equation of Brenton and Hill. Every statement is proved in Lean 4 with Mathlib, uses only the standard axioms, and
has no `sorry` or `native_decide`. Registered as
[PALOMAR-2026-11-27-000035](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-27-000035) in the
[Palomar registry](https://palomar-registry.org/).

## What a Giuga sequence is

A *Giuga sequence* is a finite set of integers n₁ < n₂ < … < nₘ, each greater than 1, with

    1/n₁ + 1/n₂ + … + 1/nₘ − 1/(n₁·n₂·…·nₘ)   a whole number.

That whole number is the sequence's *value*. The simplest example is {2, 3, 5}: 1/2 + 1/3 + 1/5 − 1/30 = 1.

They come from **Giuga's conjecture** (1950), an open problem: an integer n > 1 is prime exactly when
1^(n−1) + 2^(n−1) + … + (n−1)^(n−1) ≡ −1 (mod n). A counterexample would have to be a composite number whose prime
factors form a Giuga sequence. J. M. Borwein, D. Borwein, P. B. Borwein and R. Girgensohn studied these sequences in
"Giuga's conjecture on primality" (*Amer. Math. Monthly* 103, 1996) and closed the paper with a list of open
problems. Three of those are answered here.

## What is proved

| Theorem (in `Solution.lean`) | Statement | Question it answers |
|---|---|---|
| `odd_giuga_sequence` | A Giuga sequence of 26 **odd** integers, value 1 | Borwein et al., Problem 3: find a Giuga sequence of odd numbers only. Brenton and Joo (*Fibonacci Quart.* 33, 1995) also note that none was known. |
| `giuga_value_two` | A Giuga sequence of value 2 | Borwein et al., Problem 7: a Giuga sequence with value higher than 1. |
| `giuga_same_product` | Two different Giuga sequences, of values 1 and 2, with the same product | Borwein et al., Problem 8. |
| `brentonHill_value_two` | Pairwise-coprime integers > 1 with 1/n₁ + … + 1/nₘ **+** 1/(n₁·…·nₘ) = 2 | Brenton and Hill (*Pacific J. Math.* 133, 1988, p. 41): "no solution to (2) is known for n₀ > 1". |

The sequences themselves are large. They were found by a computer search, and the Lean proofs check them exactly.

## Files

- `Challenge.lean`: the four statements, each left as `sorry`, which is what a reader needs to check.
- `Solution.lean`: the complete proof. It is a self-contained copy of the library in
  [unit-fraction-solutions](https://github.com/duggiephresh/unit-fraction-solutions), which also has the witnesses,
  the search programs and independent Python verifiers.
- `comparator.json`, `formalization.yaml`: Palomar registry metadata.

Build: `lake exe cache get && lake build` (Lean 4 v4.36.0, Mathlib v4.36.0).

Companion entry: [PALOMAR-2026-11-26-000045](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-26-000045),
an odd solution of Znám's problem and a solution of the coprime variant of Erdős Problem #307.

## How this was produced

The results, the search programs and this Lean formalization were produced by AI agents (Claude, Anthropic) in a
project run by Doug Phillips. He set the goals, directed the work and is responsible for this entry, but he did not
independently verify the mathematics. Palomar lists only humans as authors, following the Leiden Declaration; the AI's
contribution is recorded in `formalization.yaml` (`automation`). Correctness of the stated theorems rests on Lean
kernel checks, re-verified by Palomar. No human mathematician has yet reviewed the work, and expert review is welcome.
