import Mathlib

/-!
# Stereographic projection is onto

Source: https://mathoverflow.net/questions/258067
Credit: @vince-gonzalez

The post asks for an algorithm finding the point of a sphere from which to project a finite point
set stereographically so that the volume of the convex hull of the image is smallest.

Formalized here is the property of the map being optimized over: stereographic projection from a
unit vector has the whole target space as its image. Every candidate center therefore produces an
image point set, and so a convex hull with a volume, which is what makes the minimization in the
post a search over all centers rather than over a subset of admissible ones.

NOT captured: the finite point set, convex hulls and their volume, the antipodal tangent plane, the
objective function, and the algorithm for the optimal center the post asks for.
-/

namespace OMA.S_mo_258067

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] (v : E) (hv : ‖v‖ = 1),
    (stereographic hv).target = Set.univ := by
  sorry

end OMA.S_mo_258067
