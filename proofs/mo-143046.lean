import OMAStatements.S_mo_143046
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_143046.main := by
  intro s
  exact convex_convexHull ℝ s
