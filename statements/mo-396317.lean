import Mathlib

/-!
The question recalls the classification of finite simple groups, whose first family is the cyclic
groups of prime order. This file states the elementary half of that entry: every group of prime
order is cyclic and simple.

Not stated here: the classification, the alternating, Lie-type or sporadic families, or anything
about automorphism groups of simple Lie algebras in characteristic `p`.

Source: https://mathoverflow.net/questions/396317
-/

namespace OMA.S_mo_396317

theorem main :
    ∀ (G : Type) [Group G] (p : ℕ) [Fact p.Prime], Nat.card G = p →
      IsCyclic G ∧ IsSimpleGroup G := by
  sorry

end OMA.S_mo_396317
