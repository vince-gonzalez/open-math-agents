import OMAStatements.S_mo_252390

-- Problem: The uniform distribution on two coins, by cell and by margin
-- Upstream: formal-conjectures statements/mo-252390.lean (declaration OMA.S_mo_252390.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Four outcomes, counted four ways. `outcomes` is `Finset.univ` on `Fin 2 × Fin 2` and `diff` is an
`if`, so every claim is a card the kernel can evaluate.

Checked outside Lean first: each of the four cells holds exactly one outcome, the two margins agree,
`diff ω.1 ω.2 = 1` on exactly the two unequal outcomes, and `diff ω.2 ω.2 = 1` on none - that last
one is `0` because `diff a a` is `0` by definition, independent of the distribution. -/
theorem OMA.solution : type_of% @OMA.S_mo_252390.main := by
  decide
