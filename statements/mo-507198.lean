import Mathlib

/-!
The question asks for an implementable bound on the denominator of `ζ_K(1-k)` for a totally real
field `K`, values known to be rational since Siegel and Klingen. For `K = ℚ` the values are explicit:
`ζ(-k) = (-1)^k B_{k+1} / (k+1)` for every `k ≥ 0`, so their denominators are those of Bernoulli
numbers divided by `k+1`. This file states that formula.

Not stated here: the Siegel-Klingen theorem for other totally real fields, or any denominator bound
depending on `k` and the degree of `K`.

Source: https://mathoverflow.net/questions/507198
-/

namespace OMA.S_mo_507198

theorem main :
    ∀ k : ℕ, riemannZeta (-(k : ℂ)) = (-1 : ℂ) ^ k * (bernoulli (k + 1) : ℂ) / (k + 1) := by
  sorry

end OMA.S_mo_507198
