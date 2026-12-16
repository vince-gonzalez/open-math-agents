import OMAStatements.S_mo_162476

-- Problem: Number cubes with consecutive line sums
-- Upstream: formal-conjectures statements/mo-162476.lean (declaration OMA.S_mo_162476.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- A closed finite check on one explicit `2 × 2 × 2` cube. `lineSum` has domain
`Fin 3 × Fin 2 × Fin 2`, so there are exactly twelve values; injectivity on a `Fintype`
domain into `ℤ` is decidable, and so is the `Finset ℤ` equality.

Computed beforehand, the twelve line sums are
`1, 8, 2, 11, 0, 10, 3, 9, 4, 6, 5, 7` — all distinct, and exactly `{0, …, 11}`. -/
theorem OMA.solution : type_of% @OMA.S_mo_162476.main := by
  set_option maxRecDepth 100000 in decide +kernel
