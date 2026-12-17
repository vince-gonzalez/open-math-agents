import OMAStatements.S_mo_48407
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_48407.main := by
  intro G M _ _ m
  exact MulAction.mem_fixedPoints
