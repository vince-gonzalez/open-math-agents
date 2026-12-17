import OMAStatements.S_mo_194855

-- Problem: A relation satisfied by every permutation of three letters
-- Upstream: formal-conjectures statements/mo-194855.lean (declaration OMA.S_mo_194855.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- `Equiv.Perm (Fin 3)` has six elements with decidable equality, so `x * x * (r⁻¹ * x * r) ^ 2 = 1`
is six checks. Verified outside Lean first by composing permutations directly with `r` the
transposition of `1` and `2`: all six pass. -/
theorem OMA.solution : type_of% @OMA.S_mo_194855.main := by
  decide
