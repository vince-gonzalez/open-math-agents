import OMAStatements.S_mo_339212
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_339212.main := by
  intro R M _ _ _ v
  exact ExteriorAlgebra.ι_sq_zero v
