import Mathlib

open Filter
open scoped BigOperators Pointwise

private def sumsOfDistinctPowers (d k : ℕ) : Set ℕ :=
  {x | ∃ s : Finset ℕ, (∀ i ∈ s, k ≤ i) ∧ ∑ i ∈ s, d ^ i = x}

def wishpool_target_prop : Prop :=
  ∀ D : Finset ℕ, (∀ d ∈ D, 3 ≤ d) →
    1 ≤ ∑ d ∈ D, (d - 1 : ℚ)⁻¹ →
    ∀ᶠ n in atTop, n ∈ ∑ d ∈ D, sumsOfDistinctPowers d 0
