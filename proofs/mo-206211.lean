import OMAStatements.S_mo_206211

-- Problem: A 2x2 determinant vanishes over the field of two elements
-- Upstream: formal-conjectures statements/mo-206211.lean (declaration OMA.S_mo_206211.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Everything ranges over `ZMod 2`, so the first conjunct is 64 tuples and the second is arithmetic.
Checked outside Lean first: all 64 tuples satisfying the hypotheses also satisfy `c*f - d*e = 0`, no
exceptions, and `1*1 + 1*1 = 0` in characteristic two. The kernel settles both. -/
theorem OMA.solution : type_of% @OMA.S_mo_206211.main := by
  decide
