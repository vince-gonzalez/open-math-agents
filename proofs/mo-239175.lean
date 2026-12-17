import OMAStatements.S_mo_239175

-- Problem: Non-unique factorisation in N[X]
-- Upstream: formal-conjectures statements/mo-239175.lean (declaration OMA.S_mo_239175.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The first three conjuncts are polynomial identities. `ℤ[X]` is a commutative ring and
`ℕ[X]` a commutative semiring, so `ring` normalises both sides in each:

* `(X ^ 2 - X + 1) * (X ^ 2 + X + 1) = X ^ 4 + X ^ 2 + 1`, and times `(X + 1)` this is the sextic;
* `(X ^ 4 + X ^ 2 + 1) * (X + 1) = X ^ 5 + X ^ 4 + X ^ 3 + X ^ 2 + X + 1`;
* `(X ^ 3 + 1) * (X ^ 2 + X + 1) = X ^ 5 + X ^ 4 + X ^ 3 + X ^ 2 + X + 1`.

The last conjunct separates the two `ℕ[X]` factorisations. If `X ^ 4 + X ^ 2 + 1 = X ^ 3 + 1`
then their degree-4 coefficients agree, but the left is `1` and the right is `0`; taking
`coeff 4` of the assumed equality and evaluating the `if`s gives `1 = 0`. -/
theorem OMA.solution : type_of% @OMA.S_mo_239175.main := by
  refine ⟨by ring, by ring, by ring, ?_⟩
  intro h
  have h4 := congrArg (fun p : Polynomial ℕ => Polynomial.coeff p 4) h
  simp only [Polynomial.coeff_add, Polynomial.coeff_X_pow, Polynomial.coeff_one] at h4
  norm_num at h4
