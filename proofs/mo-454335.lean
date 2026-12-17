import OMAStatements.S_mo_454335
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_454335.main := by
  intro R M _ _ _ A a b h
  exact Subtype.ext h
