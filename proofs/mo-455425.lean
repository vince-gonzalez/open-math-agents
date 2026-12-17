import OMAStatements.S_mo_455425

-- Problem: two polynomial bijections of the real line
-- Upstream: formal-conjectures statements/mo-455425.lean (declaration OMA.S_mo_455425.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

open Filter Topology

/-- `x ↦ x + 1` is the equivalence `Equiv.addRight 1`, so its bijectivity is immediate.

For `x ↦ x ^ 101 + x ^ 3 + 17`:

* injectivity comes from strict monotonicity. Both exponents are odd, so `Odd.strictMono_pow`
  gives `a ^ 101 < b ^ 101` and `a ^ 3 < b ^ 3` from `a < b`, and adding the two inequalities and
  the constant is `linarith`. (This is spelled out rather than assembled from `StrictMono.add`,
  which this Mathlib does not have.)
* surjectivity is `Continuous.surjective`, which needs the two limits. For `x ≤ -1` we have
  `x ^ 101 ≤ 0`, an odd power of a non-positive number, and `x ^ 3 ≤ x`, so the function is
  eventually below `x + 17` along `atBot`; for `1 ≤ x` it is eventually above `x + 17`, since
  `x ^ 101 ≥ 0` and `x ^ 3 ≥ x`. Both comparison functions are affine, so they run off to the
  right ends, and the monotone-comparison lemmas carry the limits across. -/
theorem OMA.solution : type_of% @OMA.S_mo_455425.main := by
  constructor
  · exact (Equiv.addRight (1 : ℝ)).bijective
  · have h101 : Odd 101 := by rw [Nat.odd_iff]
    have h3 : Odd 3 := by rw [Nat.odd_iff]
    have hmono : StrictMono (fun x : ℝ => x ^ 101 + x ^ 3 + 17) := by
      intro a b hab
      have e1 : a ^ 101 < b ^ 101 := h101.strictMono_pow hab
      have e2 : a ^ 3 < b ^ 3 := h3.strictMono_pow hab
      simp only
      linarith
    have hcont : Continuous (fun x : ℝ => x ^ 101 + x ^ 3 + 17) := by continuity
    refine ⟨hmono.injective, hcont.surjective ?_ ?_⟩
    · refine tendsto_atTop_mono' atTop ?_ (tendsto_atTop_add_const_right atTop (17 : ℝ) tendsto_id)
      filter_upwards [eventually_ge_atTop (1 : ℝ)] with x hx
      have h1 : (0 : ℝ) ≤ x ^ 101 := by positivity
      have h2 : x ≤ x ^ 3 := by nlinarith [sq_nonneg x, sq_nonneg (x - 1)]
      simp only [id_eq]
      linarith
    · refine tendsto_atBot_mono' atBot ?_ (tendsto_atBot_add_const_right atBot (17 : ℝ) tendsto_id)
      filter_upwards [eventually_le_atBot (-1 : ℝ)] with x hx
      have hx0 : x ≤ 0 := by linarith
      have h1 : x ^ 101 ≤ 0 := h101.pow_nonpos hx0
      have h2 : x ^ 3 ≤ x := by nlinarith [sq_nonneg x, sq_nonneg (x + 1)]
      simp only [id_eq]
      linarith
