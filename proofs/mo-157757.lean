import OMAStatements.S_mo_157757
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_157757.main := by
  intro X Y _ _ f s hs hf
  exact hs.image hf
