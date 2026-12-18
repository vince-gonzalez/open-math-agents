import OMAStatements.S_mo_215084
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_215084.main := by
  intro α s a b c hab hbc
  exact s.trans' hab hbc
