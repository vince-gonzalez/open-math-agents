import Mathlib

/-!
The question asks why the values `L(1, χ_d)` of quadratic Dirichlet L-functions seem smaller for even
`d`. Every value under discussion is nonzero: for every real (quadratic) Dirichlet character `χ`, that is
`χ ^ 2 = 1` and `χ ≠ 1`, the value `L(1, χ)` is nonzero (Dirichlet). This file states that.

Not stated here: the sign or size of `L(1, χ_d)`, its maximum over even `d`, or any comparison with
`log log d` or `e ^ γ`.

Source: https://mathoverflow.net/questions/434864
-/

namespace OMA.S_mo_434864

theorem main :
    ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N), χ ^ 2 = 1 → χ ≠ 1 →
      χ.LFunction 1 ≠ 0 := by
  sorry

end OMA.S_mo_434864
