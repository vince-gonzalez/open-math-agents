import OMAStatements.S_mo_490637

-- Problem: A weighted binomial expectation inequality
-- Upstream: formal-conjectures statements/mo-490637.lean (declaration OMA.S_mo_490637.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Closed and finite. `n` runs over `Finset.Icc 7 150`, and each side is `E (n / 3) f`, a ratio of
two sums over `Finset.Icc 1 (n / 3)` - at most fifty terms - of binomial coefficients weighted by
`w k = (2 * k - 1).choose k`. Those are rationals built from naturals, and `≤` on `ℚ` is decidable,
so the kernel can settle all 144 cases by arithmetic.

Checked outside Lean first with exact rationals, 144 values of `n`, no violation. Two things in that
check are worth recording, because they are what a mirror can get wrong:

* The truncated subtraction is load-bearing. `Nat.choose (n - 1 - 2 * k) k` uses `ℕ` subtraction, so
  once `2 * k` passes `n - 1` the argument is `0` and the coefficient is `Nat.choose 0 k = 0` for the
  `k ≥ 1` in range, not a coefficient of a negative upper index. The mirror was written to return `0`
  in exactly that range so that it agrees with what Lean will compute.
* The inequality is tight. At `n = 7` the two sides are equal, ratio exactly `1`, so this is true as
  stated with `≥` and would be false with `>`. -/
theorem OMA.solution : type_of% @OMA.S_mo_490637.main := by
  decide +kernel
