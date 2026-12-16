import OMAStatements.S_mo_424366

-- Problem: $K_4$ or n vertices without triangles
-- Upstream: formal-conjectures statements/mo-424366.lean:0 (declaration OMA.S_mo_424366.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

namespace OMA.P_mo_424366

/-- Any two distinct vertices of `Fin 4` leave a third vertex distinct from both.
Finite and closed, so kernel evaluation settles it. -/
private lemma exists_third : ∀ a b : Fin 4, a ≠ b → ∃ c : Fin 4, a ≠ c ∧ b ≠ c := by decide

end OMA.P_mo_424366

/-- If `G` is complete the left disjunct holds outright. Otherwise take a non-edge `a ≠ b`
and any third vertex `c`: the triple `a, b, c` is pairwise distinct and fails to be a
triangle already at the edge `a-b`. -/
theorem OMA.solution : type_of% @OMA.S_mo_424366.main := by
  intro G
  by_cases h : ∀ a b : Fin 4, a ≠ b → G.Adj a b
  · exact Or.inl h
  · push_neg at h
    obtain ⟨a, b, hab, hadj⟩ := h
    obtain ⟨c, hac, hbc⟩ := OMA.P_mo_424366.exists_third a b hab
    exact Or.inr ⟨a, b, c, hab, hac, hbc, fun hc => hadj hc.1⟩
