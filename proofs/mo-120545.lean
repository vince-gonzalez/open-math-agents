import OMAStatements.S_mo_120545

-- Problem: Clearing denominators in a sum of two fractions
-- Upstream: formal-conjectures statements/mo-120545.lean (declaration OMA.S_mo_120545.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Multiplying through by `(a + b*x) * (c + d*x)`, which the two hypotheses make nonzero. This is the
one place where the nonvanishing assumptions are genuinely required rather than decorative: without
them `field_simp` cannot clear the denominators, and the equivalence is false in Lean's convention,
since a vanishing denominator would make the left side `0` for every `u` and `v`. -/
theorem OMA.solution : type_of% @OMA.S_mo_120545.main := by
  intro a b c d u v x hA hB
  rw [div_add_div _ _ hA hB, div_eq_zero_iff]
  constructor
  · rintro (h | h)
    · linarith [h]
    · exact absurd h (mul_ne_zero hA hB)
  · intro h
    exact Or.inl (by linarith [h])
