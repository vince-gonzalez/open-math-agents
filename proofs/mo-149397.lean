import OMAStatements.S_mo_149397

-- Problem: Some term is at least any value below the mean
-- Upstream: formal-conjectures statements/mo-149397.lean (declaration OMA.S_mo_149397.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The averaging argument, by contradiction. If every `X i` were below `t`, the sum would be strictly
below `n * t`, so the mean would be strictly below `t`, contradicting `t ≤ mean`. The hypothesis
`0 < n` is needed twice: to know the index type is nonempty, so that a sum of strict inequalities is
itself strict, and to divide by `n` without reversing the inequality. -/
theorem OMA.solution : type_of% @OMA.S_mo_149397.main := by
  intro n hn X t ht
  by_contra hc
  push_neg at hc
  haveI : Nonempty (Fin n) := Fin.pos_iff_nonempty.mp hn
  have hnpos : (0 : ℝ) < n := by exact_mod_cast hn
  have hsum : ∑ i, X i < n * t := by
    have h1 : ∑ i, X i < ∑ _i : Fin n, t :=
      Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun i _ => hc i
    simpa [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] using h1
  rw [le_div_iff₀ hnpos] at ht
  nlinarith [ht, hsum]
