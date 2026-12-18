import OMAStatements.S_mo_57958
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_57958.main := by
  intro K V _ _ _ f x y
  exact map_add f x y
