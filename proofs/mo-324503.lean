import OMAStatements.S_mo_324503

-- Problem: SPP_n = TSPP_n * TSSCPP_{2n} for plane partition product formulas
-- Upstream: formal-conjectures statements/mo-324503.lean (declaration OMA.S_mo_324503.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxRecDepth 100000 in
/-- The claim is only about `1 ≤ n ≤ 6`, so `interval_cases n` turns it into six closed
equations between rational numbers. `SPP`, `TSPP` and `TSSCPP2` are computable (finite products
over `Finset.Icc` in `ℚ`), so the kernel evaluates each side and `decide +kernel` compares them.

Checked in exact rational arithmetic before compiling (`Fraction`), with no zero denominator in
any factor for `n ≤ 6`:

| n | SPP n | TSPP n * TSSCPP2 n |
|---|---|---|
| 1 | 2 | 2 |
| 2 | 10 | 10 |
| 3 | 112 | 112 |
| 4 | 2772 | 2772 |
| 5 | 151008 | 151008 |
| 6 | 18076916 | 18076916 | -/
theorem OMA.solution : type_of% @OMA.S_mo_324503.main := by
  intro n h1 h2
  interval_cases n <;> decide +kernel
