import Mathlib

/-!
# The hull of an intersection sits inside the intersection of the hulls

Source: https://mathoverflow.net/questions/332406
Credit: @vince-gonzalez

Given convex bounded polytopes `P₂ ⊆ P₁` whose vertex sets meet, the post asks whether the
polytope `P = Conv(V(P₂) ∩ V(P₁))` has a name and whether it can be computed in polynomial
time.

Formalized here is the containment that places `P` relative to the two it is built from: for
any sets `s` and `t`, `convexHull (s ∩ t) ⊆ convexHull s ∩ convexHull t`. Taking `s` and `t`
to be the vertex sets, the hull of the shared vertices lies inside both original polytopes, so
`P ⊆ P₂ ⊆ P₁` without any computation.

NOT captured: there is no polytope here, no vertex set, no boundedness or finiteness, and no
half-space presentation. Nothing addresses whether `P` has a standard name, and no algorithm
or complexity bound is given — the post's computational question is untouched. The containment
is also only one inclusion; it is not an equality.
-/

namespace OMA.S_mo_332406

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (s t : Set E),
    convexHull ℝ (s ∩ t) ⊆ convexHull ℝ s ∩ convexHull ℝ t := by
  sorry

end OMA.S_mo_332406
