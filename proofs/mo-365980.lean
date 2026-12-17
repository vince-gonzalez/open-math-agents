import OMAStatements.S_mo_365980
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_365980.main := by
  intro G _ N _
  exact QuotientGroup.ker_mk' N
