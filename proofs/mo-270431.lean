import OMAStatements.S_mo_270431
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_270431.main := by
  intro R M _ _ _ p
  exact Submodule.ker_mkQ p
