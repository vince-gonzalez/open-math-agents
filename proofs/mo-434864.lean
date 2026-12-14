import OMAStatements.S_mo_434864
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_434864.main := fun _ _ _ _ hχ =>
  DirichletCharacter.LFunction_apply_one_ne_zero hχ
