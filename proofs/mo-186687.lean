import OMAStatements.S_mo_186687
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_186687.main := by
  intro k _ p _
  exact CharP.cast_eq_zero k p
