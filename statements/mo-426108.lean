import Mathlib

/-!
# A normed space is locally convex

Source: https://mathoverflow.net/questions/426108
Credit: @vince-gonzalez

The post observes that Schwartz's work on vector-valued distributions treats only values in a
locally convex Hausdorff topological vector space, and asks what the theory looks like for values
in a TVS that is not locally convex.

Formalized here is the hypothesis Schwartz's setting assumes and the post proposes to drop: every
normed space over `ℝ` is locally convex. This marks the boundary of the classical theory — the
spaces it covers are exactly those with a convex neighbourhood basis at zero, and the balls of a
norm provide one.

NOT captured: there is no distribution, no test function, no duality and no vector-valued
pairing. Nothing here is a non-locally-convex space — the statement asserts local convexity
rather than working without it — and `Lᵖ` for `p < 1`, the standard example the post has in mind,
does not appear. The question of what survives without local convexity is untouched.
-/

namespace OMA.S_mo_426108

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E],
    LocallyConvexSpace ℝ E := by
  sorry

end OMA.S_mo_426108
