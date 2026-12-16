import OMAStatements.S_mo_126852

-- Problem: A polynomial identity behind a^5+b^5=c^5+d^5
-- Upstream: formal-conjectures statements/mo-126852.lean (declaration OMA.S_mo_126852.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The target is a polynomial identity in `x` and `y` over `ℚ`, so `ring` closes it once the
two variables are introduced. The denominators (`y / 3`, `-35 / 81`) are fine: `ring`
normalises in a field. -/
theorem OMA.solution : type_of% @OMA.S_mo_126852.main := by
  intro x y
  ring
