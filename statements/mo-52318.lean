import Mathlib

/-!
# A prime below `p` that is a quadratic non-residue mod `p`

The question (in its title) asks whether, for a given prime `p`, there is always a prime `ℓ < p`
that is not a quadratic residue mod `p`. Formalized: exactly for which primes `p` such an `ℓ`
exists. "Not a quadratic residue mod `p`" is read as "not a square in `ZMod p`".

Source: https://mathoverflow.net/questions/52318
-/

namespace OMA.S_mo_52318

theorem main : ∀ p : ℕ, p.Prime →
    ((∃ ℓ : ℕ, ℓ.Prime ∧ ℓ < p ∧ ¬ IsSquare (ℓ : ZMod p)) ↔ p ≠ 2) := by
  sorry

end OMA.S_mo_52318
