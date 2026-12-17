import OMAStatements.S_mo_230490

-- Problem: Solving x * y = a for y in a field
-- Upstream: formal-conjectures statements/mo-230490.lean (declaration OMA.S_mo_230490.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The content is that `x ≠ 0` comes free rather than being assumed. If `x * y = a` and `a ≠ 0` then
`x` cannot be zero, since `0 * y = 0`; once that is known, dividing gives `y = a / x`. The converse is
`x * (a / x) = a`, which needs exactly that same `x ≠ 0`.

So the hypothesis `a ≠ 0` is doing the work on both sides: without it, `x = 0, y` anything would
satisfy the left side and fail the right. -/
theorem OMA.solution : type_of% @OMA.S_mo_230490.main := by
  intro K _ a x y ha
  constructor
  · intro h
    have hx : x ≠ 0 := by
      rintro rfl
      exact ha (by simpa using h.symm)
    exact ⟨hx, by field_simp [hx]; linarith [h] ⟩
  · rintro ⟨hx, rfl⟩
    field_simp
