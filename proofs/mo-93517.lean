import OMAStatements.S_mo_93517
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_93517.main := by
  intro C _ X Y f
  exact CategoryTheory.Groupoid.inv_comp f
