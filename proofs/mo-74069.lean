import OMAStatements.S_mo_74069
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_74069.main := by
  intro p q x
  exact Polynomial.eval_comp
