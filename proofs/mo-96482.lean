import OMAStatements.S_mo_96482
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_96482.main := by
  intro X Y _ _ h
  exact h.continuous_symm
