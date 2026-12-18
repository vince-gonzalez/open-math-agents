import Mathlib

/-!
# A continuous function on a compact set attains a maximum

Source: https://mathoverflow.net/questions/295683
Credit: @vince-gonzalez

For an `n`-dimensional compact Riemannian manifold `M` without boundary and a geodesic ball `B(r)`,
the post asks about the sharp form of the Sobolev and Poincaré inequalities for `u ∈ W^{1,p}`.

Formalized here is the boundedness that compactness supplies, and which such inequalities quantify:
a continuous real function on a nonempty compact set attains a maximum there. A Sobolev inequality
bounds a norm of `u` by a norm of its derivative; that any bound at all exists on a compact domain
is this, and the inequalities refine it to an explicit constant.

NOT captured: there is no manifold, no Riemannian metric, no geodesic ball and no dimension; there
is no Sobolev space `W^{1,p}`, no exponent `p`, no gradient and no inequality with a constant. The
function here is merely continuous, not weakly differentiable, and the post's question about sharp
constants is untouched.
-/

namespace OMA.S_mo_295683

theorem main : ∀ (X : Type) [TopologicalSpace X] (s : Set X) (f : X → ℝ),
    IsCompact s → s.Nonempty → ContinuousOn f s → ∃ x ∈ s, IsMaxOn f s x := by
  sorry

end OMA.S_mo_295683
