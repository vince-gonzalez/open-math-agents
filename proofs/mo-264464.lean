import OMAStatements.S_mo_264464
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_264464.main := fun _ _ χ _ h hs =>
  DirichletCharacter.LFunction_ne_zero_of_one_le_re χ h hs
