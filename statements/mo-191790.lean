import Mathlib

/-!
# The Hilbert polynomial construction is additive

Source: https://mathoverflow.net/questions/191790
Credit: @vince-gonzalez

The post takes the semigroup ring `k[[X^a, X^b, X^c]]`, notes that the length of `R/m^(n+1)`
eventually agrees with `e₀(n+1) - e₁`, and asks for the computational complexity of computing those
coefficients.

Formalized here is a structural property of the Hilbert polynomial construction: it is additive in
its input, being the value of a linear map. The Hilbert polynomial is read off a Hilbert series, and
additivity in that series is what lets the computation be decomposed along a filtration or a short
exact sequence, which is the step any complexity analysis of it builds on.

NOT captured: numerical semigroups and the ring `k[[X^a, X^b, X^c]]`, Cohen-Macaulayness and
dimension one, the length function, the multiplicity `e₀` and Chern number `e₁`, and the complexity
question the post asks.
-/

namespace OMA.S_mo_191790

theorem main : ∀ (F : Type) [Field F] [CharZero F] (d : ℕ) (p q : Polynomial F),
    Polynomial.hilbertPoly (p + q) d
      = Polynomial.hilbertPoly p d + Polynomial.hilbertPoly q d := by
  sorry

end OMA.S_mo_191790
