import Mathlib

/-!
# The determinant is multiplicative

Source: https://mathoverflow.net/questions/335205
Credit: @vince-gonzalez

Over `R = ℤ[t^{±}]`, with `M` a finitely generated `R`-module presented by a matrix `A` in
`0 → Rᵐ → Rⁿ → M → 0`, usually with `A` square and `det A ≠ 0`, the post asks how to find a
presentation matrix of small dimension.

Formalized here is the invariant that constrains such a search: the determinant is
multiplicative, `det (A * B) = det A * det B`. Changing basis on either side of a presentation
multiplies `A` by invertible matrices, so `det A` is pinned down up to units — which is why the
determinant survives as the Alexander polynomial and why one cannot shrink a presentation
freely.

NOT captured: the ring here is an arbitrary commutative ring, not `ℤ[t^{±}]`; there is no module,
no presentation, no exact sequence and no `det A ≠ 0` hypothesis. Nothing addresses the minimal
dimension of a presentation matrix, which is the post's question, and no change-of-basis
invariance is stated.
-/

namespace OMA.S_mo_335205

theorem main : ∀ (R : Type) [CommRing R] (n : ℕ) (A B : Matrix (Fin n) (Fin n) R),
    (A * B).det = A.det * B.det := by
  sorry

end OMA.S_mo_335205
