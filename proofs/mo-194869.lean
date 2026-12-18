import OMAStatements.S_mo_194869
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_194869.main := by
  intro n m φ h
  rw [PowerSeries.coeff_trunc, if_pos h]
