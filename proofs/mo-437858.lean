import OMAStatements.S_mo_437858
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_437858.main := by
  intro f hf
  exact hf.tendsto_atTop_zero
