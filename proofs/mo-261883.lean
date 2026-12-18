import OMAStatements.S_mo_261883
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_261883.main := by
  intro X _ u a φ hφ h
  exact h.comp hφ.tendsto_atTop
