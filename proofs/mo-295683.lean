import OMAStatements.S_mo_295683
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_295683.main := by
  intro X _ s f hs hne hf
  exact hs.exists_isMaxOn hne hf
