import OMAStatements.S_mo_404695
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_404695.main := by
  intro α s f x hx
  exact Set.indicator_of_mem hx f
