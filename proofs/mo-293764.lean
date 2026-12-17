import OMAStatements.S_mo_293764

-- Problem: Convolutions of divisor-power sums in the odd-odd case
-- Upstream: formal-conjectures statements/mo-293764.lean (declaration OMA.S_mo_293764.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxRecDepth 1000000 in
/-- The claim is a bounded statement — `∀ n ∈ Finset.Icc 1 60` — over computable data: `conv` is a
finite sum over `Finset.Ico 1 n` and `ArithmeticFunction.sigma k` sums `d ^ k` over `n.divisors`.
So the whole proposition is decidable and the kernel can evaluate it.

Checked in exact integer arithmetic before compiling: both identities hold for every `n` from 1 to
60, with no exceptions —

  `12 * conv 1 1 n = 5 * σ₃ n + (1 - 6 n) * σ₁ n`        (e.g. `n = 12`: both sides `8232`)
  `240 * conv 1 3 n = 21 * σ₅ n - 10 (3 n - 1) * σ₃ n - σ₁ n`

The largest quantity the kernel has to build is `conv 1 3 60 = 68623436`, so `maxRecDepth` is
raised for the unfolding depth rather than for size. -/
theorem OMA.solution : type_of% @OMA.S_mo_293764.main := by
  decide +kernel
