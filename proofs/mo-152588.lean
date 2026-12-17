import OMAStatements.S_mo_152588

-- Problem: The modular curve X_0(11) is not a CM elliptic curve
-- Upstream: formal-conjectures statements/mo-152588.lean (declaration OMA.S_mo_152588.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- `X0_11 = ⟨0, -1, 1, -10, -20⟩`, so Mathlib's standard quantities evaluate to
`b₂ = 0 + 4 * (-1) = -4`, `b₄ = 2 * (-10) + 0 * 1 = -20`, `b₆ = 1 ^ 2 + 4 * (-20) = -79` and
`b₈ = 0 * (-20) + 4 * (-1) * (-20) - 0 + (-1) * 1 - (-10) ^ 2 = -21`. Hence

* `c₄ = b₂ ^ 2 - 24 * b₄ = 16 + 480 = 496`;
* `Δ = -b₂ ^ 2 * b₈ - 8 * b₄ ^ 3 - 27 * b₆ ^ 2 + 9 * b₂ * b₄ * b₆`
  `= 336 + 64000 - 168507 - 56880 = -161051`.

Unfolding the definitions turns each of the first three conjuncts into closed rational
arithmetic, which `norm_num` settles (`496 ^ 3 = 122023936`, so
`c₄ ^ 3 / Δ = -122023936 / 161051`).

For the last conjunct, an integer `n` with `c₄ ^ 3 / Δ = n` would give
`161051 * n = -122023936` over `ℤ` after clearing the denominator and casting down. But
`161051 = 11 ^ 5` and `122023936 = 496 ^ 3 = 2 ^ 12 * 31 ^ 3` share no factor, so the
equation has no integer solution and `omega` closes the goal. -/
theorem OMA.solution : type_of% @OMA.S_mo_152588.main := by
  have hc : OMA.S_mo_152588.X0_11.c₄ = 496 := by
    norm_num [OMA.S_mo_152588.X0_11, WeierstrassCurve.c₄, WeierstrassCurve.b₂,
      WeierstrassCurve.b₄]
  have hd : OMA.S_mo_152588.X0_11.Δ = -161051 := by
    norm_num [OMA.S_mo_152588.X0_11, WeierstrassCurve.Δ, WeierstrassCurve.b₂,
      WeierstrassCurve.b₄, WeierstrassCurve.b₆, WeierstrassCurve.b₈]
  refine ⟨hc, hd, by rw [hc, hd]; norm_num, ?_⟩
  rintro ⟨n, hn⟩
  rw [hc, hd] at hn
  have h2 : (161051 : ℚ) * (n : ℚ) = -122023936 := by
    rw [← hn]; norm_num
  have h3 : (161051 : ℤ) * n = -122023936 := by exact_mod_cast h2
  omega
