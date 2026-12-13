import Mathlib

/-!
# Is `x^n - x - 1` irreducible in `ℤ[x]`?

The question asks whether `x^n - x - 1` is irreducible in `ℤ[x]` for every `n ∈ ℕ`, since the
standard irreducibility criteria do not apply. Formalized: the exact set of `n` for which it is
irreducible. For `n = 1` the polynomial is `-1`, a unit, so it is not irreducible there.

Source: https://mathoverflow.net/questions/177789
-/

namespace OMA.S_mo_177789

open Polynomial

theorem main : ∀ n : ℕ, Irreducible (X ^ n - X - 1 : ℤ[X]) ↔ n ≠ 1 := by
  sorry

end OMA.S_mo_177789
