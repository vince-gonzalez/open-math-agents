import OMAStatements.S_mo_258916
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_258916.main := by
  intro E _ c
  constructor
  · intro x; abel
  · intro x y
    rw [dist_eq_norm, dist_eq_norm, sub_sub_sub_cancel_left, norm_sub_rev]
