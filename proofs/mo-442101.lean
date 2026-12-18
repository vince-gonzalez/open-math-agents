import OMAStatements.S_mo_442101
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_442101.main := by
  intro C D _ _ F X
  exact F.map_id X
