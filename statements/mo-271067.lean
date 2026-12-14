import Mathlib

/-!
The question recalls that for the symmetric group there is a "good" bijection between conjugacy
classes and irreducible representations, both being indexed by partitions. The conjugacy-class
side of that indexing is the fact that two permutations of a finite set are conjugate exactly when
they have the same cycle type. This file states it for `Fin n`.

Not stated here: the representation side (Specht modules), any bijection for sporadic groups or the
Monster, or the equality of the two counts for general finite groups.

Source: https://mathoverflow.net/questions/271067
-/

namespace OMA.S_mo_271067

theorem main :
    ∀ (n : ℕ) (σ τ : Equiv.Perm (Fin n)), IsConj σ τ ↔ σ.cycleType = τ.cycleType := by
  sorry

end OMA.S_mo_271067
