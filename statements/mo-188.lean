import Mathlib

/-!
The question asks for the right notion of determinant of a bilinear pairing `A : V ⊗ V → R`. In
coordinates, a change of basis by an invertible matrix `P` replaces the Gram matrix `A` by `Pᵀ A P`,
so the determinant changes by the square `det(P)²`; this is why the determinant of a pairing is
naturally a map `⋀ⁿV ⊗ ⋀ⁿV → R` rather than a scalar. This file states that transformation rule over
any commutative ring.

Not stated here: the coordinate-free construction via top exterior powers, or any discussion of volume
forms.

Source: https://mathoverflow.net/questions/188
-/

namespace OMA.S_mo_188

theorem main :
    ∀ (R : Type) [CommRing R] (n : ℕ) (A P : Matrix (Fin n) (Fin n) R),
      (P.transpose * A * P).det = P.det ^ 2 * A.det := by
  sorry

end OMA.S_mo_188
