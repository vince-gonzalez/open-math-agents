import Mathlib

/-!
# A map with vanishing differential is constant

Source: https://mathoverflow.net/questions/108963
Credit: @vince-gonzalez

The post asks whether the smooth maps from a compact manifold `M` into `N` that are tangent to the
leaves of a foliation of `N` still form a Fréchet manifold, and what its tangent space is.

Formalized here is the degenerate case of tangency, which the general question specializes to: being
tangent to the leaves means the differential of the map lands in the tangent distribution of the
foliation, so when the leaves are points that distribution is zero, and a differentiable map with
everywhere vanishing differential is constant. This is what fixes the endpoints of the codimension
range the post asks about.

NOT captured: manifolds, Fréchet manifolds, foliations of intermediate codimension, leaves and
tangent distributions, sections of pullback bundles, smoothness beyond first order, and the tangent
space the post asks to identify.
-/

namespace OMA.S_mo_108963

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (f : E → ℝ),
    Differentiable ℝ f → (∀ x, fderiv ℝ f x = 0) → ∀ x y, f x = f y := by
  sorry

end OMA.S_mo_108963
