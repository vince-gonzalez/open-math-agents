import OMAStatements.S_mo_320639

-- Problem: Three points on the unit circle at one height must repeat an abscissa
-- Upstream: formal-conjectures statements/mo-320639.lean (declaration OMA.S_mo_320639.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Pigeonhole on a quadratic. Fix `y`; then every `xᵢ` satisfies `xᵢ ^ 2 = 1 - y ^ 2`, so any two of
them differ by a sign, and three numbers cannot all differ from one another when only two values are
available.

Written as a chain rather than a case split on sign: from `x₁ ^ 2 = x₂ ^ 2` we get
`(x₁ - x₂) * (x₁ + x₂) = 0` by `linear_combination h₁ - h₂`, which is exact subtraction of the two
hypotheses and needs no positivity. If `x₁ ≠ x₂` the first factor is nonzero, so `x₁ + x₂ = 0`, and
likewise `x₁ + x₃ = 0` when `x₁ ≠ x₃`; those two give `x₂ = x₃` by `linarith`. Nothing here needs
`y ^ 2 ≤ 1`, and the statement does not assume it - the argument runs even where the circle equation
has no real solutions at all, in which case the hypotheses are contradictory and anything follows.

The second conjunct is the concrete witness, `(±3/5, ±4/5)`, settled by `9/25 + 16/25 = 1` in each of
the four sign combinations. -/
theorem OMA.solution : type_of% @OMA.S_mo_320639.main := by
  constructor
  · intro x₁ x₂ x₃ y h₁ h₂ h₃
    by_cases hx12 : x₁ = x₂
    · exact Or.inl hx12
    by_cases hx13 : x₁ = x₃
    · exact Or.inr (Or.inl hx13)
    refine Or.inr (Or.inr ?_)
    have e₂ : (x₁ - x₂) * (x₁ + x₂) = 0 := by linear_combination h₁ - h₂
    have e₃ : (x₁ - x₃) * (x₁ + x₃) = 0 := by linear_combination h₁ - h₃
    have s₂ : x₁ + x₂ = 0 := by
      rcases mul_eq_zero.mp e₂ with h | h
      · exact absurd (by linarith : x₁ = x₂) hx12
      · exact h
    have s₃ : x₁ + x₃ = 0 := by
      rcases mul_eq_zero.mp e₃ with h | h
      · exact absurd (by linarith : x₁ = x₃) hx13
      · exact h
    linarith
  · intro x hx y hy
    -- `fin_cases` cannot eliminate a `Finset ℝ` literal: with classical `DecidableEq ℝ` the
    -- deduplication sits behind `Decidable.rec` and dependent elimination gets stuck on it.
    -- Unfolding membership to a disjunction of equations avoids the eliminator entirely.
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx hy
    rcases hx with rfl | rfl <;> rcases hy with rfl | rfl <;> norm_num
