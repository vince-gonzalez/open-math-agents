import OMAStatements.S_mo_496763
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_496763.main := by
  intro X Y _ _ f hf a b
  exact hf.dist_eq a b
