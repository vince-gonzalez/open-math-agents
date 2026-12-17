import OMAStatements.S_mo_335205
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_335205.main := by
  intro R _ n A B
  exact Matrix.det_mul A B
