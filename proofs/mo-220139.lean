import OMAStatements.S_mo_220139
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_220139.main := by
  intro X Y _ _ f hf
  exact hf.injective
