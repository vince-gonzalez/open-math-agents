import OMAStatements.S_mo_263432

-- Problem: The inscribed disc sits in the unit square, and the square's diameter is sqrt 2
-- Upstream: formal-conjectures statements/mo-263432.lean (declaration OMA.S_mo_263432.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Three elementary facts about the unit square, each a polynomial consequence of its hypotheses, so
each falls to `nlinarith` once it is given the right products.

* The disc of radius `1/2` about `(1/2, 1/2)` lies in the square. Dropping `(y - 1/2) ^ 2 ≥ 0` from
  the hypothesis leaves `(x - 1/2) ^ 2 ≤ 1/4`, which expands to `x ^ 2 ≤ x`; with `x ^ 2 ≥ 0` that
  gives `0 ≤ x`, and `x * (x - 1) ≤ 0` gives `x ≤ 1`. The same in `y`.
* Any two points of the square are within squared distance `2`. For each coordinate,
  `(x₁ - x₂) ^ 2 ≤ 1` because `(1 - x₁) * (1 - x₂) ≥ 0` and `x₁ * x₂ ≥ 0` together say exactly
  `x₁ + x₂ - 2 * x₁ * x₂ ≤ 1`, and `x ^ 2 ≤ x` on `[0, 1]` turns that into the bound. Those are the
  products handed to `nlinarith`.
* The diagonal attains it: `1 + 1 = 2`, so the bound in the second part is sharp and not slack. -/
theorem OMA.solution : type_of% @OMA.S_mo_263432.main := by
  refine ⟨?_, ?_, by norm_num⟩
  · intro x y h
    refine ⟨?_, ?_, ?_, ?_⟩
    · nlinarith [sq_nonneg (y - 1/2), sq_nonneg x]
    · nlinarith [sq_nonneg (y - 1/2), sq_nonneg (x - 1)]
    · nlinarith [sq_nonneg (x - 1/2), sq_nonneg y]
    · nlinarith [sq_nonneg (x - 1/2), sq_nonneg (y - 1)]
  · intro x₁ y₁ x₂ y₂ hx1 hx1' hy1 hy1' hx2 hx2' hy2 hy2'
    nlinarith [mul_nonneg (sub_nonneg.mpr hx1') (sub_nonneg.mpr hx2'),
      mul_nonneg hx1 hx2, mul_nonneg (sub_nonneg.mpr hy1') (sub_nonneg.mpr hy2'),
      mul_nonneg hy1 hy2, sq_nonneg (x₁ - x₂), sq_nonneg (y₁ - y₂)]
