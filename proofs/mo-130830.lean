import OMAStatements.S_mo_130830

-- Problem: A square product from a tensor-square decomposition
-- Upstream: formal-conjectures statements/mo-130830.lean (declaration OMA.S_mo_130830.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The target is four closed numerical claims about natural numbers, so `norm_num` evaluates
both sides of each and closes the conjunction.

Checked in exact integer arithmetic before compiling:
`128 ^ 2 = 16384 = 6435 + 8008 + 1820 + 120 + 1`;
`3 * 130 * 128 * 6435 * 8008 * 1820 * 120 = 561823403581440000 = 749548800 ^ 2`;
`248 ^ 2 = 61504 = 3875 + 27000 + 30380 + 248 + 1`;
`3 * 250 * 248 * 248 * 3875 * 27000 * 30380 = 146618193960000000000 = 12108600000 ^ 2`. -/
theorem OMA.solution : type_of% @OMA.S_mo_130830.main := by
  norm_num
