import OMAStatements.S_mo_314219

-- Problem: Asymptotics for sum involving Euler numbers
-- Upstream: formal-conjectures statements/mo-314219.lean (declaration OMA.S_mo_314219.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- A closed finite check: `m` ranges over `Finset.Icc 2 4` and `n` over `Finset.range 8`,
so there are 24 instances of `Ident`, each an equality of two explicit integer sums.

`euler2` comes from `eulList`, which is structural recursion, so the kernel can evaluate it —
the statement file itself discharges its control `(E₀, E₂, E₄, E₆) = (1, -1, 5, -61)` with
`decide +kernel`.

All 24 cases were checked beforehand in exact integer arithmetic, with no mismatch. The largest
quantity involved is `2 ^ (2 * m * (n - j))` at `m = 4`, `n = 7`, i.e. `2 ^ 56`. -/
theorem OMA.solution : type_of% @OMA.S_mo_314219.main := by
  set_option maxRecDepth 100000 in decide +kernel
