import Mathlib

/-!
# The two norm axioms a Finsler function satisfies on each tangent space

Source: https://mathoverflow.net/questions/267757
Credit: @vince-gonzalez

The post studies reversible Finsler manifolds whose Finsler function is an honest norm on
every tangent space but lacks the strong convexity of the Hessian, while still admitting a
unique minimizing geodesic between any two points (unlike the `ℓ¹` metric). It asks whether
the exponential map is well defined, and if so whether it is a homeomorphism onto its image.

Formalized here is the structure that survives when strong convexity is dropped: on a real
normed space the norm satisfies the triangle inequality and is absolutely homogeneous,
`‖c • x‖ = |c| * ‖x‖`. These are exactly the two axioms the Finsler function retains on each
tangent space in the post's setting, and reversibility is the `c = -1` case of the second.

NOT captured: there is no manifold, no tangent bundle, no geodesic, and no exponential map
here, and nothing about convexity of the Hessian or uniqueness of minimizers. A single
normed space stands in for one tangent space; the question of whether `exp` is defined or a
homeomorphism is not addressed.
-/

namespace OMA.S_mo_267757

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E],
    (∀ x y : E, ‖x + y‖ ≤ ‖x‖ + ‖y‖) ∧ (∀ (c : ℝ) (x : E), ‖c • x‖ = |c| * ‖x‖) := by
  sorry

end OMA.S_mo_267757
