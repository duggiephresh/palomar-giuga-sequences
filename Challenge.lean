module

public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Nat.GCD.Basic
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Group.Nat.Even

/-!
# Giuga sequences and the Brenton–Hill equation: four existence statements

A *Giuga sequence* (Borwein–Borwein–Borwein–Girgensohn, "Giuga's conjecture on primality", Amer. Math. Monthly 103
(1996) 40–50) is a finite increasing sequence of integers `n₁ < … < nₘ` with `∑ 1/nᵢ − ∏ 1/nᵢ` a natural number,
its *value*. Below, a sequence is a `Finset ℕ` of integers `> 1`.

1. **An odd Giuga sequence** (BBBG 1996, Problem 3: "Find a Giuga sequence which consists of odd factors … only").
   Brenton–Joo (Fibonacci Quart. 33, 1995) also note that no such solution was known.
2. **Brenton–Hill's equation (2) with `n₀ = 2`.** Pairwise-coprime integers `> 1` with `∑ 1/x + 1/∏ x = 2`.
   Brenton–Hill (Pacific J. Math. 133, 1988, p. 41): "no solution to (2) is known for n₀ > 1".
3. **A Giuga sequence of value greater than 1** (BBBG 1996, Problem 7).
4. **Two distinct Giuga sequences with the same product** (BBBG 1996, Problem 8).
-/

public section

namespace GiugaSequences

theorem odd_giuga_sequence :
    ∃ S : Finset ℕ, 1 < S.card ∧ (∀ x ∈ S, Odd x ∧ 1 < x) ∧
      ∃ v : ℕ, 0 < v ∧ (∑ x ∈ S, (x : ℚ)⁻¹) - (∏ x ∈ S, (x : ℚ))⁻¹ = v := by
  sorry

theorem brentonHill_value_two :
    ∃ S : Finset ℕ, (∀ x ∈ S, 1 < x) ∧ (S : Set ℕ).Pairwise Nat.Coprime ∧
      (∑ x ∈ S, (x : ℚ)⁻¹) + (∏ x ∈ S, (x : ℚ))⁻¹ = 2 := by
  sorry

theorem giuga_value_gt_one :
    ∃ T : Finset ℕ, (∀ x ∈ T, 1 < x) ∧
      ∃ v : ℕ, 1 < v ∧ (∑ x ∈ T, (x : ℚ)⁻¹) - (∏ x ∈ T, (x : ℚ))⁻¹ = v := by
  sorry

theorem giuga_same_product :
    ∃ T₁ T₂ : Finset ℕ, T₁ ≠ T₂ ∧ (∀ x ∈ T₁, 1 < x) ∧ (∀ x ∈ T₂, 1 < x) ∧
      (∃ v : ℕ, 0 < v ∧ (∑ x ∈ T₁, (x : ℚ)⁻¹) - (∏ x ∈ T₁, (x : ℚ))⁻¹ = v) ∧
      (∃ w : ℕ, 0 < w ∧ (∑ x ∈ T₂, (x : ℚ)⁻¹) - (∏ x ∈ T₂, (x : ℚ))⁻¹ = w) ∧
      ∏ x ∈ T₁, x = ∏ x ∈ T₂, x := by
  sorry

end GiugaSequences

end
