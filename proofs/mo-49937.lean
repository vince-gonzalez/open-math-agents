import OMAStatements.S_mo_49937
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_49937.main := by
  intro f hf m n hmn
  exact hf.map_mul_of_coprime hmn
