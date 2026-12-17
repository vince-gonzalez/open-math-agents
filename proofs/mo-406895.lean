import OMAStatements.S_mo_406895
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_406895.main := by
  intro X _ e f x y
  refine ⟨e.dist_eq x y, ?_, e.symm_apply_apply x⟩
  simp [IsometryEquiv.trans_apply, f.dist_eq, e.dist_eq]
