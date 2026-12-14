import OMAStatements.S_mo_203935
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_203935.main := by
  intro Ω _ μ _ X hint hindep hident
  have h := ProbabilityTheory.strong_law_ae (μ := μ) X hint hindep hident
  simpa [smul_eq_mul] using h
