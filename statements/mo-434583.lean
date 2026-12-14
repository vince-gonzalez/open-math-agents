import Mathlib

/-!
The question asks for an overview of Zhang's 2022 preprint on Landau-Siegel zeros, which concerns
how close to `s = 1` a real zero of `L(s, χ)` for a real character `χ` can lie. The classical
starting point is Dirichlet's theorem that `L(1, χ) ≠ 0` for every nontrivial Dirichlet character.
This file states that, for characters of any modulus `N ≥ 1`.

Not stated here: any lower bound for `L(1, χ)`, any zero-free region near `s = 1`, or Zhang's
claimed bound.

Source: https://mathoverflow.net/questions/434583
-/

namespace OMA.S_mo_434583

theorem main :
    ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N), χ ≠ 1 → χ.LFunction 1 ≠ 0 := by
  sorry

end OMA.S_mo_434583
