import OMAStatements.S_mo_235186
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_235186.main := by
  intro k _ p _ _ x y
  exact add_pow_char x y p
