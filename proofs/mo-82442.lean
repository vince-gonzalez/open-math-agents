import OMAStatements.S_mo_82442
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_82442.main := by
  intro n f hf
  exact hf.continuous
