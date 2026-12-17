import Mathlib

/-!
# Isometric embeddings compose, and are injective

Source: https://mathoverflow.net/questions/119332
Credit: @vince-gonzalez

The post asks whether a simple Riemannian metric on the two-disc — geodesics without
conjugate points, strictly convex boundary — can always be embedded isometrically into a
Zoll two-sphere, on which every geodesic is closed with the same length, and asks the same
in dimension `n`.

Formalized here are the two facts that make "embedded isometrically" a usable notion: a
composition of isometries is an isometry, so such embeddings can be chained, and an isometry
is injective, so it really is an embedding of the source into the target.

NOT captured: there is no Riemannian metric, no disc or sphere, no geodesic, no conjugate
point, and no convexity of a boundary. Nothing here is Zoll, and no extension of a metric
from a disc to a sphere is produced. The spaces are bare metric spaces and the maps bare
isometries; the post's existence question is not addressed.
-/

namespace OMA.S_mo_119332

theorem main : ∀ (X Y Z : Type) [MetricSpace X] [MetricSpace Y] [MetricSpace Z]
    (f : X → Y) (g : Y → Z), Isometry f → Isometry g →
    Isometry (g ∘ f) ∧ Function.Injective f := by
  sorry

end OMA.S_mo_119332
