import OMAStatements.S_mo_115003
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_115003.main := by
  intro a r hr0 hr1 hstep
  have key : ∀ n, |a n| ≤ r ^ n * |a 0| := by
    intro n
    induction n with
    | zero => simp
    | succ k ih =>
      calc |a (k + 1)| ≤ r * |a k| := hstep k
        _ ≤ r * (r ^ k * |a 0|) := mul_le_mul_of_nonneg_left ih hr0
        _ = r ^ (k + 1) * |a 0| := by ring
  refine ⟨key, ?_⟩
  have hlim : Filter.Tendsto (fun n : ℕ => r ^ n * |a 0|) Filter.atTop (nhds 0) := by
    have h := tendsto_pow_atTop_nhds_zero_of_lt_one hr0 hr1
    simpa using h.mul_const |a 0|
  exact squeeze_zero_norm (fun n => by simpa [Real.norm_eq_abs] using key n) hlim
