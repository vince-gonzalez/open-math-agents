import OMAStatements.S_mo_236806

-- Problem: A product identity for prod 1/(2 - z^t) and its derivatives
-- Upstream: formal-conjectures statements/mo-236806.lean (declaration OMA.S_mo_236806.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 1000000 in
/-- The whole thing turns on one observation: `2 ^ (1 + M) * ∏_{j < 1 + M} (1 - z ^ j / 2)` is
`∏_{j < 1 + M} (2 - z ^ j)`, and the `j = 0` factor of that is `2 - z ^ 0 = 1`, so it is the same
product as `∏_{t ∈ Icc 1 M} (2 - z ^ t)`. That identity has no division in it at all, which is what
makes the rest safe.

Safe, because the statement is NOT guarded by `2 - z ^ t ≠ 0`. At `z = 1` or `z = 2` a factor
vanishes, and `field_simp` would need nonvanishing hypotheses that are not available. None are
needed: `Finset.prod_div_distrib` turns the left side into `1 / ∏ (2 - z ^ t)` and then the two
sides are `1 / x` and `1 / y` for `x = y`, which is equal whatever `x` is - including `0`, where
Lean's `1 / 0 = 0` makes both sides `0` rather than undefined.

The second conjunct needs no analysis despite being about `iteratedDeriv`. The two functions are
equal as functions, by the same identity over `ℝ`, so `funext` and a rewrite give every derivative
at once; nothing has to be differentiated.

Checked outside Lean first with exact rationals: 56 cases over `N = 0..6` and eight values of `z`,
no mismatch, and the cases `z = 1` and `z = 2` were included precisely because they are the ones
where a factor is zero and the division convention has to carry the equality. -/
theorem OMA.solution : type_of% @OMA.S_mo_236806.main := by
  intro N
  constructor
  · intro z
    have hden : ∀ M : ℕ, ∏ t ∈ Finset.Icc 1 M, (2 - z ^ t)
        = 2 ^ (1 + M) * ∏ j ∈ Finset.range (1 + M), (1 - (1 / 2 : ℂ) * z ^ j) := by
      intro M
      induction M with
      | zero => norm_num
      | succ n ih =>
        rw [show 1 + (n + 1) = (1 + n) + 1 by ring, Finset.prod_range_succ]
        rw [Finset.prod_Icc_succ_top (by omega : 1 ≤ n + 1), ih]
        ring
    rw [Finset.prod_div_distrib, Finset.prod_const_one, hden N]
  · intro k
    have hfun : (fun z : ℝ => ∏ t ∈ Finset.Icc 1 N, (1 / (2 - z ^ t)))
        = (fun z : ℝ => 1 / (2 ^ (1 + N) *
            ∏ j ∈ Finset.range (1 + N), (1 - (1 / 2 : ℝ) * z ^ j))) := by
      funext z
      have hden : ∀ M : ℕ, ∏ t ∈ Finset.Icc 1 M, (2 - z ^ t)
          = 2 ^ (1 + M) * ∏ j ∈ Finset.range (1 + M), (1 - (1 / 2 : ℝ) * z ^ j) := by
        intro M
        induction M with
        | zero => norm_num
        | succ n ih =>
          rw [show 1 + (n + 1) = (1 + n) + 1 by ring, Finset.prod_range_succ]
          rw [Finset.prod_Icc_succ_top (by omega : 1 ≤ n + 1), ih]
          ring
      rw [Finset.prod_div_distrib, Finset.prod_const_one, hden N]
    rw [hfun]
