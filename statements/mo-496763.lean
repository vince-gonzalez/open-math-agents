import Mathlib

/-!
# An isometry preserves distances

Source: https://mathoverflow.net/questions/496763
Credit: @vince-gonzalez

The post asks for a better understanding of Günther's trick, used by Matthias Günther in his proof
of Nash's isometric embedding theorem.

Formalized here is the condition that theorem produces: an isometry preserves distances. Nash's
theorem embeds a Riemannian manifold into Euclidean space so that the induced metric agrees with
the original, and Günther's trick is a device for solving the resulting partial differential
equation; what the solution delivers is a map with this property.

NOT captured: there is no manifold, no Riemannian metric, no embedding and no partial differential
equation; there is no implicit function theorem, no Nash–Moser iteration and nothing of Günther's
trick itself, which is the whole subject of the post. Isometry is a hypothesis here, not a
conclusion.
-/

namespace OMA.S_mo_496763

theorem main : ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    Isometry f → ∀ a b : X, dist (f a) (f b) = dist a b := by
  sorry

end OMA.S_mo_496763
