import Mathlib

/-!
# Membership in an eigenspace

Source: https://mathoverflow.net/questions/32810
Credit: @vince-gonzalez

By a theorem of Uhlenbeck the Laplacian of a generic Riemannian metric has simple eigenvalues, and
the post asks whether the same holds for a generic Kähler metric.

Formalized here is what it means for a vector to belong to an eigenvalue's eigenspace: `x` lies in
the `μ`-eigenspace of `f` exactly when `f x = μ • x`. An eigenvalue being *simple* is the statement
that this space is one-dimensional, so the post's question is a question about these spaces, and
this is their defining property.

NOT captured: there is no manifold, no metric, no Kähler structure and no Laplacian; there is no
genericity, no Baire-category or transversality argument, and crucially no simplicity — nothing
here says an eigenspace has dimension one, which is the whole content of the question. The operator
is an arbitrary endomorphism of an arbitrary vector space.
-/

namespace OMA.S_mo_32810

theorem main : ∀ (K V : Type) [Field K] [AddCommGroup V] [Module K V]
    (f : Module.End K V) (μ : K) (x : V),
    x ∈ Module.End.eigenspace f μ ↔ f x = μ • x := by
  sorry

end OMA.S_mo_32810
