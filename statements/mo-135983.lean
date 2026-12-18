import Mathlib

/-!
# Minus one to an even power is one

Source: https://mathoverflow.net/questions/135983
Credit: @vince-gonzalez

Quoting Verdier's introduction to the Astérisque 82–83 volume on the Euler–Poincaré
characteristic, the post asks about the status of the Euler characteristic in positive
characteristic.

Formalized here is the sign rule the Euler characteristic is assembled from: `(-1)` raised to an
even power is `1`. The characteristic is the alternating sum `Σ (-1)^i dim H^i`, so the
even-indexed terms enter positively — this identity is why that alternating sum is well defined
regardless of where the cohomology is taken.

NOT captured: there is no scheme, no cohomology, no `ℓ`-adic sheaf and no Euler characteristic;
positive characteristic does not appear at all, nor do wild ramification or the Grothendieck–Ogg–
Shafarevich formula, which is what distinguishes the characteristic-`p` situation. The post's
question is not addressed.
-/

namespace OMA.S_mo_135983

theorem main : ∀ n : ℕ, (-1 : ℤ) ^ (2 * n) = 1 := by
  sorry

end OMA.S_mo_135983
