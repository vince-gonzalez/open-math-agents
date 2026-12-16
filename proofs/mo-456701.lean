import OMAStatements.S_mo_456701

-- Problem: An identity for the ratio of two partial Bell polynomials
-- Upstream: formal-conjectures statements/mo-456701.lean (declaration OMA.S_mo_456701.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The target is a closed finite check: `ℓ` ranges over `Finset.Icc 1 2` and `m` over
`Finset.range 13`, so there are 26 cases, each an equality of explicit rationals.

`B` is built from `bellAux`, which is fuel-bounded structural recursion, so the kernel can
evaluate it -- the statement file itself discharges its control `B 4 2 = 4 ∧ B 5 2 = 0` with
`decide +kernel`. The largest value needed here is `B 28 2`.

All 26 ratios were computed beforehand in exact rational arithmetic and match `(ℓ + 2m)^2`:
for `ℓ = 1` they run `1, 9, 25, …, 625` and for `ℓ = 2` they run `4, 16, 36, …, 676`. No
denominator `B (ℓ + 2m) ℓ` is zero, so no case relies on Lean's `x / 0 = 0` convention. -/
theorem OMA.solution : type_of% @OMA.S_mo_456701.main := by
  set_option maxRecDepth 100000 in decide +kernel
