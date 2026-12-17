import Mathlib

/-!
# The distance to a point is one-Lipschitz

Source: https://mathoverflow.net/questions/210083
Credit: @vince-gonzalez

The post asks whether, for almost every radius, the topology of a metric ball stops changing near
that radius, citing Grove-Shiohama critical points and Rifford's result that almost every radius is
regular for the distance function.

Formalized here is the regularity the distance function always has, whatever its critical points
do: `x ↦ dist x y` is Lipschitz with constant one. Distance functions are generally not smooth,
which is why Morse theory cannot be applied to them directly; the one-Lipschitz bound is what
survives, and it is what almost-everywhere differentiability results for them rest on.

NOT captured: Riemannian manifolds, geodesics, Grove-Shiohama critical points, regular values,
diffeomorphism of balls, and the almost-everywhere statements the post asks about.
-/

namespace OMA.S_mo_210083

theorem main : ∀ (X : Type) [MetricSpace X] (y : X),
    LipschitzWith 1 (fun x : X => dist x y) := by
  sorry

end OMA.S_mo_210083
