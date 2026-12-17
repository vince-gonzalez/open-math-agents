import OMAStatements.S_mo_414796

-- Problem: An S-unit equation and the size of log(23^5)/log(2*23*9*109)
-- Upstream: formal-conjectures statements/mo-414796.lean (declaration OMA.S_mo_414796.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- The first conjunct is arithmetic: `23 ^ 5 = 6436343`, `109 * 9 ^ 5 = 6436341`, difference 2.

The other two pin a ratio of logarithms to four decimals, which no `norm_num` extension can do
directly - but the quotient only has to be compared with a rational, and that turns into a single
comparison of integers. Since `Real.log 45126 > 0`,

    1.4628 < 5 * log 23 / log 45126   ⟺   14628 * log 45126 < 50000 * log 23
                                     ⟺   log (45126 ^ 14628) < log (23 ^ 50000)
                                     ⟸   45126 ^ 14628 < 23 ^ 50000

and the upper bound is the same step with 14629 the other way round. Those two inequalities are
between literals, so the kernel settles them with its native arithmetic.

Checked outside Lean first: the ratio is 1.46283085..., and the three integers have 68,085, 68,087
and 68,090 digits respectively, so each comparison clears by a margin of several digits rather than
resting on the last one. -/
theorem OMA.solution : type_of% @OMA.S_mo_414796.main := by
  have hD : (2 * 23 * 9 * 109 * 1 : ℝ) = 45126 := by norm_num
  have hLpos : 0 < Real.log 45126 := Real.log_pos (by norm_num)
  have hlow : (14628 : ℝ) * Real.log 45126 < 50000 * Real.log 23 := by
    -- norm_num refuses an exponent this large; the kernel has GMP and does not care.
    have hnat : (45126 : ℕ) ^ 14628 < 23 ^ 50000 := by
      first | decide +kernel | norm_num | decide
    have hreal : (45126 : ℝ) ^ (14628 : ℕ) < (23 : ℝ) ^ (50000 : ℕ) := by exact_mod_cast hnat
    have h := Real.log_lt_log (by positivity) hreal
    rw [Real.log_pow, Real.log_pow] at h
    push_cast at h
    linarith
  have hhigh : (50000 : ℝ) * Real.log 23 < 14629 * Real.log 45126 := by
    have hnat : (23 : ℕ) ^ 50000 < 45126 ^ 14629 := by
      first | decide +kernel | norm_num | decide
    have hreal : (23 : ℝ) ^ (50000 : ℕ) < (45126 : ℝ) ^ (14629 : ℕ) := by exact_mod_cast hnat
    have h := Real.log_lt_log (by positivity) hreal
    rw [Real.log_pow, Real.log_pow] at h
    push_cast at h
    linarith
  -- `a < b / c` with `0 < c` is `a * c < b`; the lemma for that has been renamed more than once,
  -- so every spelling it has carried is tried, with `field_simp` as the fallback that needs no name.
  refine ⟨by norm_num, ?_, ?_⟩
  · rw [hD, Real.log_pow]
    first
      | (rw [lt_div_iff₀ hLpos]; push_cast; linarith)
      | (rw [lt_div_iff hLpos]; push_cast; linarith)
      | (rw [lt_div_iff' hLpos]; push_cast; linarith)
      | (rw [gt_iff_lt, lt_div_iff₀ hLpos]; push_cast; linarith)
      | (field_simp; push_cast; linarith)
  · rw [hD, Real.log_pow]
    first
      | (rw [div_lt_iff₀ hLpos]; push_cast; linarith)
      | (rw [div_lt_iff hLpos]; push_cast; linarith)
      | (rw [div_lt_iff' hLpos]; push_cast; linarith)
      | (field_simp; push_cast; linarith)
