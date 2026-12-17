import Mathlib

/-!
# Spheres are closed

Source: https://mathoverflow.net/questions/464786
Credit: @vince-gonzalez

The post observes that a separable infinite-dimensional Hilbert space is diffeomorphic to its unit
sphere, and asks what Riemannian structures connected Hilbert manifolds carry.

Formalized here is the elementary topological property of the object in that statement: in any
normed space, a sphere of given centre and radius is a closed set. Closedness is what makes the
sphere a submanifold rather than merely a subset, which the post's diffeomorphism presupposes.

NOT captured: infinite dimensionality, separability, smooth structures on the sphere, the
diffeomorphism with the whole space, and the Riemannian question the post is asking.
-/

namespace OMA.S_mo_464786

theorem main : ∀ (E : Type) [NormedAddCommGroup E] (c : E) (r : ℝ),
    IsClosed (Metric.sphere c r) := by
  sorry

end OMA.S_mo_464786
