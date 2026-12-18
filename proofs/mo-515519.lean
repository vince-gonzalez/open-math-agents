import OMAStatements.S_mo_515519
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_515519.main := by
  intro x hx q
  exact hx.ne_rat q
