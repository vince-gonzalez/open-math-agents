import OMAStatements.S_mo_414916
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_414916.main := by
  intro R M _ _ _ s hs
  exact Submodule.fg_span hs
