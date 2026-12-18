import OMAStatements.S_mo_118130
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_118130.main := by
  intro α _ μ f hf hfi
  exact MeasureTheory.integral_eq_zero_iff_of_nonneg hf hfi
