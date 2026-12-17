import OMAStatements.S_mo_330087
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_330087.main := by
  intro C _ X Y f
  exact CategoryTheory.Category.id_comp f
