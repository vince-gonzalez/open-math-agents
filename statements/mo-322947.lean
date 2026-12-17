import Mathlib

/-!
# A self-isometry is invertible, and distances obey the triangle inequality

Source: https://mathoverflow.net/questions/322947
Credit: @vince-gonzalez

For a locally compact, separable, connected and σ-compact metric space `(X, d)` whose isometry
group acts transitively, the post asks whether `X` is topologically the inverse limit of
homogeneous manifolds.

Formalized here are the two facts the homogeneity argument runs on: a self-isometry of `X` is
invertible, with `e.symm (e x) = x`, so the isometries form a group that can act; and the
metric satisfies the triangle inequality between a point, its image and its preimage, which is
what bounds how far a transitive action can move a point in one step.

NOT captured: there is no transitivity, no local compactness, separability, connectedness or
σ-compactness, no isometry group as a topological group, no manifold, and no inverse limit or
projective system. The post's question — whether `X` is such a limit — is untouched.
-/

namespace OMA.S_mo_322947

theorem main : ∀ (X : Type) [MetricSpace X] (e : X ≃ᵢ X) (x : X),
    e.symm (e x) = x ∧ dist (e x) (e.symm x) ≤ dist (e x) x + dist x (e.symm x) := by
  sorry

end OMA.S_mo_322947
