import OMAStatements.S_mo_434583
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_434583.main := fun _ _ _ hχ =>
  DirichletCharacter.LFunction_apply_one_ne_zero hχ
