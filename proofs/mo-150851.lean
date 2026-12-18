import OMAStatements.S_mo_150851
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_150851.main := by
  intro α β γ δ _ _ _ _ ξ η κ
  exact ProbabilityTheory.Kernel.comp_assoc ξ η κ
