import Mathlib

/-!
# In characteristic p the derivative of a p-th power vanishes

Source: https://mathoverflow.net/questions/331734
Credit: @vince-gonzalez

Over an algebraically closed field `k` of characteristic `p > 0`, with integers
`1 < eᵢ < p`, the post asks which conditions on the `eᵢ` make the rational function
`ω = 1 / ∏ⱼ (x - Pⱼ)^{eⱼ}` an exact differential.

Formalized here is the phenomenon that governs exactness in characteristic `p`: the
derivative of a `p`-th power is zero, `derivative (f ^ p) = 0`. This is why the image of `d`
is so much smaller than in characteristic zero — every `p`-th power is a constant for the
derivation — and it is the reason the exponents `eⱼ` matter at all.

NOT captured: there is no rational function, no differential form, and no notion of exactness
here; `ω` itself does not appear, nor do the points `Pⱼ` or the exponents `eⱼ`, and the
constraint `1 < eᵢ < p` is absent. This is a statement about polynomials, not about the
function field of a curve, and it gives no condition on the `eᵢ`.
-/

namespace OMA.S_mo_331734

theorem main : ∀ (k : Type) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p] (f : Polynomial k),
    Polynomial.derivative (f ^ p) = 0 := by
  sorry

end OMA.S_mo_331734
