import Mathlib

/-!
The question asks how far brute-force sieve computations have verified bounds of the form
`|ψ(x) - x| ≤ c √x` for the Chebyshev function `ψ(x) = ∑_{n ≤ x} Λ(n)`. An unconditional explicit bound of
Chebyshev type holds for every `x ≥ 1`: `ψ(x) ≤ x log 4 + 2 √x log x`. This file states that.

Not stated here: any bound of the form `|ψ(x) - x| ≤ c √x`, any computational range, or anything about
zeros of the zeta function.

Source: https://mathoverflow.net/questions/497927
-/

namespace OMA.S_mo_497927

theorem main :
    ∀ x : ℝ, 1 ≤ x →
      Chebyshev.psi x ≤ Real.log 4 * x + 2 * Real.sqrt x * Real.log x := by
  sorry

end OMA.S_mo_497927
