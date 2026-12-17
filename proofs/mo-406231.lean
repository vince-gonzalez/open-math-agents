import OMAStatements.S_mo_406231
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_406231.main := by
  intro p hp
  exact Polynomial.finite_setOfPred_isRoot hp
