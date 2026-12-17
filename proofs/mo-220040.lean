import OMAStatements.S_mo_220040

-- Problem: No linear map from a plane onto a 15-dimensional space
-- Upstream: formal-conjectures statements/mo-220040.lean (declaration OMA.S_mo_220040.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Dimension counting. A surjection cannot raise finite dimension, so surjectivity would give
`finrank ℝ (Fin 15 → ℝ) ≤ finrank ℝ (Fin 2 → ℝ)`, that is `15 ≤ 2`.

`LinearMap.finrank_le_finrank_of_surjective` needs the domain to be a finite module, which
`Fin 2 → ℝ` is, and the two dimensions evaluate to 15 and 2 by `Module.finrank_fin_fun`. No basis has
to be exhibited and no rank-nullity argument is needed. -/
theorem OMA.solution : type_of% @OMA.S_mo_220040.main := by
  intro f hf
  have h := LinearMap.finrank_le_finrank_of_surjective hf
  first
    | simp [Module.finrank_fin_fun] at h
    | (rw [Module.finrank_fin_fun, Module.finrank_fin_fun] at h; omega)
    | simp at h
