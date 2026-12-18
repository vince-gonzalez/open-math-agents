import OMAStatements.S_mo_284354
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_284354.main := by
  intro α s t ht hst
  exact ht.subset hst
