import OMAStatements.S_mo_254698

-- Problem: the maps g1, g2 act on the surface x*y - z^2 + 1 = 0 in Z^3
-- Upstream: formal-conjectures statements/mo-254698.lean (declaration OMA.S_mo_254698.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Both halves are polynomial identities over `ℤ` once the triple is destructured.

With `p = (x, y, z)` and the hypothesis `h : x * y - z ^ 2 + 1 = 0`:
* `g1 p = (y, x, -z)` lies on the surface because `y * x - (-z) ^ 2 + 1 = x * y - z ^ 2 + 1`;
* `g2 p = (y, x + y + 2 * z, -y - z)` lies on it because
  `y * (x + y + 2 * z) - (-y - z) ^ 2 + 1 = x * y + y ^ 2 + 2 * y * z - y ^ 2 - 2 * y * z - z ^ 2 + 1`,
  which is again `x * y - z ^ 2 + 1`.
So each goal is `h` up to ring normalisation and `linear_combination h` discharges it.
The involution `g1 (g1 p) = p` is `(x, y, - -z) = (x, y, z)`, closed by `simp`. -/
theorem OMA.solution : type_of% @OMA.S_mo_254698.main := by
  constructor
  · rintro ⟨x, y, z⟩ h
    simp only [OMA.S_mo_254698.V, Set.mem_setOf_eq, OMA.S_mo_254698.g1,
      OMA.S_mo_254698.g2] at h ⊢
    exact ⟨by linear_combination h, by linear_combination h⟩
  · rintro ⟨x, y, z⟩
    simp [OMA.S_mo_254698.g1]
