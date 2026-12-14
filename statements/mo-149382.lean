import Mathlib

/-!
The question asks whether irreducibility of an integer polynomial can be tested deterministically
faster than factoring it. A standard family whose irreducibility is known without factoring: for every
`n ≥ 1`, the cyclotomic polynomial `Φ_n` is irreducible over the rationals. This file states that.

Not stated here: any algorithm, running time, or comparison with factoring.

Source: https://mathoverflow.net/questions/149382
-/

namespace OMA.S_mo_149382

theorem main : ∀ n : ℕ, 0 < n → Irreducible (Polynomial.cyclotomic n ℚ) := by
  sorry

end OMA.S_mo_149382
