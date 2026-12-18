import OMAStatements.S_mo_72613
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_72613.main := by
  intro R _ x
  exact Tropical.add_self x
