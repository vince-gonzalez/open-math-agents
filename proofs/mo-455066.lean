import OMAStatements.S_mo_455066
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_455066.main := by
  intro E F _ _ _ _ f g hf hg
  exact hf.add hg
