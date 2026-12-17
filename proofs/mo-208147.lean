import OMAStatements.S_mo_208147

-- Problem: Which integers are integer combinations of a and b
-- Upstream: formal-conjectures statements/mo-208147.lean (declaration OMA.S_mo_208147.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Bézout in both directions.

Easy way: `gcd a b` divides both `a` and `b`, hence divides `a*x + b*y` for any `x, y`, hence divides
`n`. Casting that back from `ℤ` to `ℕ` is the only wrinkle, and `exact_mod_cast` handles it.

Hard way: if `gcd a b ∣ n`, write `n = gcd a b * m` and scale Bézout's identity
`gcd a b = a * gcdA a b + b * gcdB a b` by `m`, giving the explicit witnesses `gcdA a b * m` and
`gcdB a b * m`. Mathlib's `Int.gcd_eq_gcd_ab` supplies the coefficients, so no extended Euclid has to
be run here.

The statement holds with no positivity assumption on `a` or `b`, and at `a = b = 0` both sides say
`n = 0`. -/
theorem OMA.solution : type_of% @OMA.S_mo_208147.main := by
  intro a b n
  constructor
  · rintro ⟨x, y, h⟩
    have hd : ((Int.gcd a b : ℕ) : ℤ) ∣ (n : ℤ) := by
      rw [← h]
      exact dvd_add (Int.gcd_dvd_left.mul_right x) (Int.gcd_dvd_right.mul_right y)
    exact_mod_cast hd
  · rintro ⟨m, rfl⟩
    refine ⟨Int.gcdA a b * m, Int.gcdB a b * m, ?_⟩
    have hb := Int.gcd_eq_gcd_ab a b
    push_cast
    calc a * (Int.gcdA a b * (m : ℤ)) + b * (Int.gcdB a b * (m : ℤ))
        = (a * Int.gcdA a b + b * Int.gcdB a b) * (m : ℤ) := by ring
      _ = ((Int.gcd a b : ℕ) : ℤ) * (m : ℤ) := by rw [← hb]
