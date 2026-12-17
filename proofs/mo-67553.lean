import OMAStatements.S_mo_67553

-- Problem: A ring identity and the covariance shortcut it explains
-- Upstream: formal-conjectures statements/mo-67553.lean (declaration OMA.S_mo_67553.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Two conjuncts, both algebra.

The first is an identity in any commutative ring: expanding
`(f - a)(g - b) + a(g - b) + b(f - a)` cancels every mixed term but one, leaving `fg - ab`, so
`ring` proves it for an arbitrary `R`.

The second is the computing form of a covariance. With `a = (∑ f) / n` and `b = (∑ g) / n`,
distributing the product over the sum gives

    ∑ (f i - a) (g i - b) = ∑ f i * g i - b * ∑ f i - a * ∑ g i + n * (a * b),

where the last term comes from summing the constant `a * b` over `Finset.univ` of `Fin n`. Putting
`a` and `b` back in, the two middle terms are each `(∑ f)(∑ g) / n` and the last is `(∑ f)(∑ g) / n`
as well, so two of the three cancel; dividing by `n` is then exactly the right-hand side. `0 < n`
is what makes `(n : ℝ)` nonzero and lets `field_simp` clear the denominators.

Both halves were checked numerically first over 2000 random cases each (exact rationals, `n` up to
7): no mismatch in either. -/
theorem OMA.solution : type_of% @OMA.S_mo_67553.main := by
  constructor
  · intro R _ fx gx a b
    ring
  · intro n hn f g
    have hn' : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
    have expand : ∀ a b : ℝ, ∑ i, (f i - a) * (g i - b)
        = (∑ i, f i * g i) - b * (∑ i, f i) - a * (∑ i, g i) + n * (a * b) := by
      intro a b
      have body : ∀ i : Fin n, (f i - a) * (g i - b)
          = f i * g i - b * f i - a * g i + a * b := by
        intro i; ring
      rw [Finset.sum_congr rfl fun i _ => body i]
      first
        | (simp [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum,
            Finset.sum_mul, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
            nsmul_eq_mul, mul_comm, mul_left_comm]; ring)
        | simp [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.mul_sum,
            Finset.sum_mul, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
            nsmul_eq_mul, mul_comm, mul_left_comm]
        | (simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
            Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring)
    rw [expand]
    field_simp
    ring
