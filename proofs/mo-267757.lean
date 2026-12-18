import OMAStatements.S_mo_267757
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_267757.main := by
  intro E _ _
  refine ⟨fun x y => norm_add_le x y, fun c x => ?_⟩
  rw [norm_smul, Real.norm_eq_abs]
