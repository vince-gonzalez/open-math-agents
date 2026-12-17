import OMAStatements.S_mo_137659

-- Problem: Real zeros of (x^2-1)^2 + (y^2-1)^2
-- Upstream: formal-conjectures statements/mo-137659.lean (declaration OMA.S_mo_137659.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- A sum of two real squares vanishes only when both squares do, so a point `(x, y)` of the
zero set satisfies `(x ^ 2 - 1) ^ 2 = 0` and `(y ^ 2 - 1) ^ 2 = 0`: treating the two squares as
atoms, `linarith` gets each from the defining equation together with `sq_nonneg` for the other.
Then `sq_eq_zero_iff` gives `x ^ 2 - 1 = 0` and `y ^ 2 - 1 = 0`, which factor as
`(x - 1) * (x + 1) = 0` and `(y - 1) * (y + 1) = 0`; `ℝ` has no zero divisors, so `x = ±1` and
`y = ±1`, one case for each of the four listed points.

Conversely each of `(1, 1)`, `(1, -1)`, `(-1, 1)`, `(-1, -1)` gives `(1 - 1) ^ 2 + (1 - 1) ^ 2 = 0`,
which `norm_num` checks. -/
theorem OMA.solution : type_of% @OMA.S_mo_137659.main := by
  ext ⟨x, y⟩
  simp only [Set.mem_setOf_eq, Set.mem_insert_iff, Set.mem_singleton_iff, Prod.mk.injEq]
  constructor
  · intro h
    have hx2 : (x ^ 2 - 1) ^ 2 = 0 := by
      linarith [sq_nonneg (x ^ 2 - 1), sq_nonneg (y ^ 2 - 1)]
    have hy2 : (y ^ 2 - 1) ^ 2 = 0 := by
      linarith [sq_nonneg (x ^ 2 - 1), sq_nonneg (y ^ 2 - 1)]
    have hx : (x - 1) * (x + 1) = 0 := by
      have := sq_eq_zero_iff.mp hx2
      linear_combination this
    have hy : (y - 1) * (y + 1) = 0 := by
      have := sq_eq_zero_iff.mp hy2
      linear_combination this
    rcases mul_eq_zero.mp hx with h1 | h1 <;> rcases mul_eq_zero.mp hy with h2 | h2
    · exact Or.inl ⟨by linarith, by linarith⟩
    · exact Or.inr (Or.inl ⟨by linarith, by linarith⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨by linarith, by linarith⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨by linarith, by linarith⟩))
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> norm_num
