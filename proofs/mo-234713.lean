import OMAStatements.S_mo_234713
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_234713.main := by
  classical
  intro K _ p
  refine ⟨Polynomial.card_roots' p, fun s hs hp => ?_⟩
  have hsub : s ⊆ p.roots.toFinset := by
    intro x hx
    simp only [Multiset.mem_toFinset, Polynomial.mem_roots hp]
    exact hs x hx
  calc s.card ≤ p.roots.toFinset.card := Finset.card_le_card hsub
    _ ≤ Multiset.card p.roots := p.roots.toFinset_card_le
    _ ≤ p.natDegree := Polynomial.card_roots' p
