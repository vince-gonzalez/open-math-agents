import OMAStatements.S_mo_176735
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_176735.main := by
  intro V _ _ G _
  exact ⟨G.isSymm_lapMatrix (R := ℝ), G.posSemidef_lapMatrix (R := ℝ)⟩
