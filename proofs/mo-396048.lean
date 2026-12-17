import OMAStatements.S_mo_396048

-- Problem: Irreducibility is not preserved by substituting X^2
-- Upstream: formal-conjectures statements/mo-396048.lean (declaration OMA.S_mo_396048.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

open Polynomial

set_option maxHeartbeats 1000000 in
/-- Two counterexamples to "irreducible stays irreducible under `X ↦ X ^ 2`", one trivial and one
not.

`X - 1` is irreducible, and substituting gives `X ^ 2 - 1 = (X - 1)(X + 1)`, a factorisation into two
degree-one polynomials, neither a unit.

`X ^ 2 + 4` is irreducible over `ℚ` because it has no rational root - indeed no real one, since
`x ^ 2 + 4 ≥ 4` - and a polynomial of degree two or three over a field is irreducible exactly when it
has no root. Substituting gives `X ^ 4 + 4`, which factors by Sophie Germain's identity:

    X^4 + 4 = (X^2 + 2X + 2)(X^2 - 2X + 2)

Both factors have degree two, so neither is a unit, and the substituted polynomial is reducible. This
is the interesting half: the first example fails for the cheap reason that `X ^ 2 - 1` has roots,
while `X ^ 4 + 4` has no rational root at all and is reducible anyway, so "no root" stops being
sufficient once the degree exceeds three.

Non-unit is argued through `natDegree`: a unit in `ℚ[X]` has `natDegree = 0`, and each factor here
computes to degree one or two. -/
theorem OMA.solution : type_of% @OMA.S_mo_396048.main := by
  have nu : ∀ (q : ℚ[X]) (d : ℕ), q.natDegree = d → d ≠ 0 → ¬ IsUnit q := by
    intro q d hq hd hu
    exact hd (hq ▸ Polynomial.natDegree_eq_zero_of_isUnit hu)
  have e1 : ((X - C (1 : ℚ)).comp (X ^ 2)) = (X - C 1) * (X + C 1) := by
    simp only [sub_comp, X_comp, C_comp]
    ring
  have e2 : ((X ^ 2 + C (4 : ℚ)).comp (X ^ 2))
      = (X ^ 2 + C 2 * X + C 2) * (X ^ 2 - C 2 * X + C 2) := by
    simp only [add_comp, pow_comp, X_comp, C_comp]
    ring
  refine ⟨⟨Polynomial.irreducible_X_sub_C 1, ?_⟩, ?_, ?_, e2⟩
  · intro h
    rcases h.isUnit_or_isUnit e1 with hu | hu
    · exact nu _ 1 (by first | compute_degree! | simp [natDegree_X_sub_C]) one_ne_zero hu
    · exact nu _ 1 (by first | compute_degree! | simp [natDegree_X_add_C]) one_ne_zero hu
  · apply Polynomial.irreducible_of_degree_le_three_of_not_isRoot
    · have hd : (X ^ 2 + C (4 : ℚ)).natDegree = 2 := by compute_degree!
      simp [Finset.mem_Icc, hd]
    · intro x hx
      rw [Polynomial.IsRoot, eval_add, eval_pow, eval_X, eval_C] at hx
      nlinarith [sq_nonneg x]
  · intro h
    rcases h.isUnit_or_isUnit e2 with hu | hu
    · exact nu _ 2 (by compute_degree!) two_ne_zero hu
    · exact nu _ 2 (by compute_degree!) two_ne_zero hu
