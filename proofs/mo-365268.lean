import OMAStatements.S_mo_365268
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_365268.main := by
  intro a b ha hb
  exact add_nonneg ha hb
