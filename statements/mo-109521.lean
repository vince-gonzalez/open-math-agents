import Mathlib

/-!
The question asks for sets of transcendental numbers that are suspected to be algebraically dependent
with no conjectured relation, as test data for a solver. The basic supply of provably transcendental
numbers it relies on includes Liouville's constants: for every integer base `m ≥ 2`, the number
`∑ 1 / m ^ (k!)` is transcendental. This file states that.

Not stated here: any algebraic dependence or independence between transcendental numbers, or anything
about zeta values at odd integers.

Source: https://mathoverflow.net/questions/109521
-/

namespace OMA.S_mo_109521

theorem main : ∀ m : ℕ, 2 ≤ m → Transcendental ℤ (liouvilleNumber m) := by
  sorry

end OMA.S_mo_109521
