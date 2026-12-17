import OMAStatements.S_mo_447507

-- Problem: Counting solutions of (1-x)^2 = u*x over the field of seven elements
-- Upstream: formal-conjectures statements/mo-447507.lean (declaration OMA.S_mo_447507.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Six values of `u` and seven of `x`: forty-two evaluations, which the kernel does directly.

Checked outside Lean first, every nonzero `u` in `ZMod 7`:

    u          1  2  3  4  5  6
    solutions  0  0  1  2  0  2

matching the claimed `1` at `u = 3`, `2` at `u ∈ {4, 6}` and `0` elsewhere. The shape is the expected
one for a quadratic over a finite field - two roots, one double root, or none - with `u = 3` the
discriminant-zero case. -/
theorem OMA.solution : type_of% @OMA.S_mo_447507.main := by
  decide
