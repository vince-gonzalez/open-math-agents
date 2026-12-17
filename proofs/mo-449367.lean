import OMAStatements.S_mo_449367
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_449367.main := by
  intro X _ _ s hs
  exact hs.completeSpace_coe
