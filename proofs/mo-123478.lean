import OMAStatements.S_mo_123478
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_123478.main := by
  intro E _ _ s
  exact ⟨s.finite_toSet.isCompact_convexHull ℝ, (s.finite_toSet.isCompact_convexHull ℝ).isClosed⟩
