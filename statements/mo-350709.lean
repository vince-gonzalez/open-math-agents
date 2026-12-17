import Mathlib

/-!
# Conjugating a Hermitian matrix by a Hermitian projection stays Hermitian

Source: https://mathoverflow.net/questions/350709
Credit: @vince-gonzalez

With `A = Diag(λ₁ ≤ … ≤ λₙ)` and `P = I - wwᵀ` the projection onto a hyperplane, the post forms
`B = PAP` and asks how the eigenvectors of `B` relate to those of `A`.

Formalized here is the property of `B` that the question presupposes: if `A` and `P` are
Hermitian then so is `P * A * P`, since `(PAP)ᴴ = Pᴴ Aᴴ Pᴴ = PAP`. This is why `B` has a real
spectrum and an orthogonal eigenbasis at all, which is what makes comparing its eigenvectors
with those of `A` a sensible question.

NOT captured: there is no eigenvalue or eigenvector here, and no relationship between the
spectra of `A` and `B` — which is the whole of the post's question. `A` is not assumed diagonal
or ordered, and `P` is not assumed to be `I - wwᵀ`, idempotent, or of rank `n - 1`; only
Hermitian-ness is used.
-/

namespace OMA.S_mo_350709

theorem main : ∀ (n : ℕ) (A P : Matrix (Fin n) (Fin n) ℝ),
    A.IsHermitian → P.IsHermitian → (P * A * P).IsHermitian := by
  sorry

end OMA.S_mo_350709
