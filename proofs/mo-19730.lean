import OMAStatements.S_mo_19730
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_19730.main := by
  intro α β _ _
  exact Fintype.card_sum
