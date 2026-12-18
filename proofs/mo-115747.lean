import OMAStatements.S_mo_115747
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_115747.main := by
  intro Ω _ μ X Y hX hY h
  exact h.variance_add hX hY
