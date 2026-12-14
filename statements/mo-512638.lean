import Mathlib

/-!
The question asks whether, without the Axiom of Choice, the finitary partition principle (every
partition of a set into finite sets injects into the set) is equivalent to the finitary axiom of choice.
With choice, which Mathlib assumes, the partition principle holds: picking one element from each block
of a partition into nonempty pairwise disjoint (here also finite) sets gives an injection from the set
of blocks into the set. This file states that.

Not stated here: anything in ZF without choice, or the equivalence the question asks about.

Source: https://mathoverflow.net/questions/512638
-/

namespace OMA.S_mo_512638

theorem main :
    ∀ (A : Type) (P : Set (Set A)), (∀ s ∈ P, s.Nonempty) → (∀ s ∈ P, s.Finite) →
      P.PairwiseDisjoint id →
      ∃ f : P → A, Function.Injective f ∧ ∀ s : P, f s ∈ (s : Set A) := by
  sorry

end OMA.S_mo_512638
