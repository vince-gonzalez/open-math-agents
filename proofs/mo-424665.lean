import OMAStatements.S_mo_424665

-- Problem: A nonconstant discrete harmonic function on the three-cycle
-- Upstream: formal-conjectures statements/mo-424665.lean (declaration OMA.S_mo_424665.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- There are 27 functions `ZMod 3 → ZMod 3`, so the existential is a finite search. Searched outside
Lean first: six of them satisfy the mean-value condition `2 * f x = f (x+1) + f (x-1)` with
`f 0 ≠ f 1`, the identity `f = (0, 1, 2)` among them. The point of the problem is that the discrete
maximum principle fails here - over `ZMod 3` the condition does not force constancy, because
characteristic three makes `2 = -1` and the three-cycle closes on itself. The kernel finds a witness
by evaluation. -/
theorem OMA.solution : type_of% @OMA.S_mo_424665.main := by
  decide
