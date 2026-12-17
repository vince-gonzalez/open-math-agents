import OMAStatements.S_mo_363446
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_363446.main := by
  intro G _ H a b ha hb
  exact H.div_mem ha hb
