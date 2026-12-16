import OMAStatements.S_mo_228220

-- Problem: Number of k-ary monotone maps from 1..n+1 to 1..n+1
-- Upstream: formal-conjectures statements/mo-228220.lean:0 (declaration OMA.S_mo_228220.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The target quantifies `n` over `Finset.range 5`, so the claim is the five instances
`n = 0, 1, 2, 3, 4`. Each is a closed statement about a finite function space
`Fin (n+1) → Fin (n+1)`, so each is settled by kernel evaluation. The counts are
`1, 3, 10, 35, 126`, matching `C(2n+1, n)`.

`set_option` sits inside the tactic block on purpose: as a top-level command before the
theorem it lands where the inserted trusted check expects a declaration, and the merged
file fails to parse. -/
theorem OMA.solution : type_of% @OMA.S_mo_228220.main := by
  intro n hn
  fin_cases hn
  all_goals (set_option maxRecDepth 100000 in decide)
