import OMAStatements.S_mo_100876
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_100876.main := by
  intro f
  refine ⟨fun n => (Finset.range (n + 1)).sup f, ?_, ?_⟩
  · intro m n hmn
    refine Finset.sup_le fun i hi => Finset.le_sup ?_
    exact Finset.mem_range.2 (lt_of_lt_of_le (Finset.mem_range.1 hi) (Nat.succ_le_succ hmn))
  · intro n
    exact Finset.le_sup (Finset.mem_range.2 (Nat.lt_succ_self n))
