import OMAStatements.S_mo_250671

-- Problem: A discriminant is 0 or 1 modulo 4
-- Upstream: formal-conjectures statements/mo-250671.lean (declaration OMA.S_mo_250671.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- `4 * a * c` vanishes mod 4 whatever `a` and `c` are, so the discriminant is congruent to `b ^ 2`,
and a square is `0` or `1` mod 4 according to the parity of `b`. Splitting on that parity:

* `b = k + k` gives `b ^ 2 - 4*a*c = 4 * (k ^ 2 - a*c)`, divisible by 4;
* `b = 2*k + 1` gives `b ^ 2 - 4*a*c - 1 = 4 * (k ^ 2 + k - a*c)`, so the discriminant is `1`.

Each case is discharged by exhibiting the cofactor and using `ZMod.intCast_zmod_eq_zero_iff_dvd`,
which keeps the argument in `ℤ` where `ring` can close it; nothing is reduced in `ZMod 4` itself.
Checked outside Lean first: over `a, b, c ∈ [-6, 6]` the value of `b ^ 2 - 4*a*c` mod 4 is only ever
`0` or `1`, never `2` or `3`. -/
theorem OMA.solution : type_of% @OMA.S_mo_250671.main := by
  intro a b c
  rcases Int.even_or_odd b with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · left
    rw [ZMod.intCast_zmod_eq_zero_iff_dvd]
    exact ⟨k ^ 2 - a * c, by push_cast; ring⟩
  · right
    have h : ((((2 * k + 1) ^ 2 - 4 * a * c : ℤ)) : ZMod 4) - 1 = 0 := by
      rw [← Int.cast_one, ← Int.cast_sub, ZMod.intCast_zmod_eq_zero_iff_dvd]
      exact ⟨k ^ 2 + k - a * c, by push_cast; ring⟩
    exact sub_eq_zero.mp h
