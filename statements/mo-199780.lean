import Mathlib

/-!
# A symmetric operator has real eigenvalues

Source: https://mathoverflow.net/questions/199780
Credit: @vince-gonzalez

The post recalls Weyl's law for the eigenvalues of the Laplacian on a compact Riemannian manifold
and asks what is known about the growth of eigenvalues of more general elliptic operators.

Formalized here is the fact that makes such a growth question meaningful: every eigenvalue of a
symmetric operator on a complex inner product space is fixed by conjugation, that is, real. An
asymptotic law for `λ_k` presupposes a real spectrum that can be listed in increasing order, and
symmetry of the operator is what supplies it.

NOT captured: Riemannian manifolds and compactness, the Laplace operator, ellipticity, Weyl's law
and the constant in it, the ordering of the spectrum, and the growth estimates the post asks for.
-/

namespace OMA.S_mo_199780

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℂ E] (T : E →ₗ[ℂ] E),
    T.IsSymmetric → ∀ μ : ℂ, Module.End.HasEigenvalue T μ → (starRingEnd ℂ) μ = μ := by
  sorry

end OMA.S_mo_199780
