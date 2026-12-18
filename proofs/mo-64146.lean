import OMAStatements.S_mo_64146
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_64146.main := by
  intro G _ f
  exact mul_inv_cancel f
