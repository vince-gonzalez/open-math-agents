import Mathlib

/-!
The question concerns irrationality proofs for odd zeta values such as `ζ(5)`, whose arithmetic
nature is open, and their relation to Brown's motivic framework. In contrast, the even values are
rational multiples of powers of `π`. This file states the first two cases,
`ζ(2) = π²/6` and `ζ(4) = π⁴/90`.

Not stated here: any claim about `ζ(5)`, about Fauzan's construction, or about Brown's periods.

Source: https://mathoverflow.net/questions/515519
-/

namespace OMA.S_mo_515519

theorem main :
    riemannZeta 2 = (Real.pi : ℂ) ^ 2 / 6 ∧ riemannZeta 4 = (Real.pi : ℂ) ^ 4 / 90 := by
  sorry

end OMA.S_mo_515519
