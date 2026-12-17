import OMAStatements.S_mo_220850
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_220850.main := by
  intro α _
  exact Cardinal.aleph0_le_mk α
