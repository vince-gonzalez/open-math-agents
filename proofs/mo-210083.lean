import OMAStatements.S_mo_210083
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_210083.main := by
  intro X _ y
  exact LipschitzWith.dist_left y
