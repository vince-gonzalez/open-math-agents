import Mathlib

/-!
The question asks why Wiles' modularity method, which settles `xⁿ + yⁿ = zⁿ` for `n ≥ 5` via
the Frey-Hellegouarch curve, does not extend to general Fermat curves `axⁿ + byⁿ + czⁿ = 0`. The
exponents `3` and `4` are not reached by that argument and were settled classically (Euler and
Fermat, by descent). This file states those two cases.

Not stated here: Fermat's Last Theorem for `n ≥ 5`, any statement about general Fermat curves, or
the Frey-Hellegouarch construction.

Source: https://mathoverflow.net/questions/461277
-/

namespace OMA.S_mo_461277

theorem main : FermatLastTheoremFor 3 ∧ FermatLastTheoremFor 4 := by
  sorry

end OMA.S_mo_461277
