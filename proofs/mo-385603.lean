import OMAStatements.S_mo_385603
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_385603.main := by
  intro f g hf hg
  exact hg.comp hf
