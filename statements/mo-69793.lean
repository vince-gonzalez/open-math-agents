import Mathlib

/-!
# The quotient map onto a quotient ring is surjective

Source: https://mathoverflow.net/questions/69793
Credit: @vince-gonzalez

By the Atiyah–Jänich theorem `K⁰(X)` is represented by `[X, U(Q)]` for the Calkin algebra
`Q = B(H)/K(H)`, and the post asks about the resulting H-space structure on it.

Formalized here is the structural fact that the Calkin algebra is built from: the canonical map
from a ring onto its quotient by an ideal is surjective. `Q` is precisely such a quotient, by the
ideal of compact operators, so every element of it is the class of a bounded operator — which is
what lets statements about `Q` be checked on representatives.

NOT captured: there is no Hilbert space, no bounded or compact operator, and the ring here is
commutative while `B(H)` is not. There is no unitary group, no H-space structure, no `K⁰` and no
Atiyah–Jänich theorem. Only surjectivity of the quotient map is stated.
-/

namespace OMA.S_mo_69793

theorem main : ∀ (R : Type) [CommRing R] (I : Ideal R),
    Function.Surjective (Ideal.Quotient.mk I) := by
  sorry

end OMA.S_mo_69793
