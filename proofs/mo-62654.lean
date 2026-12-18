import OMAStatements.S_mo_62654
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_62654.main := by
  intro G H _ _ e a
  exact e.symm_apply_apply a
