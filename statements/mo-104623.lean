import Mathlib

/-!
# A measure is subadditive on unions

Source: https://mathoverflow.net/questions/104623
Credit: @vince-gonzalez

Besse's *Einstein Manifolds* asks whether the volume of normalized Einstein metrics on a given
compact manifold is bounded, and the post asks about the negative-Einstein case.

Formalized here is the property of volume that any such bound is an assertion about: a measure of a
union is at most the sum of the measures. Bounding a total volume by decomposing a manifold into
pieces and summing their volumes is exactly this inequality, applied repeatedly.

NOT captured: there is no manifold, no metric, no Einstein condition, no curvature and no
normalization; there is no Riemannian volume and no bound on anything. The measure here is an
arbitrary one on an arbitrary measurable space, and the post's question about negative Einstein
metrics is not addressed.
-/

namespace OMA.S_mo_104623

theorem main : ∀ (α : Type) [MeasurableSpace α] (μ : MeasureTheory.Measure α) (s t : Set α),
    μ (s ∪ t) ≤ μ s + μ t := by
  sorry

end OMA.S_mo_104623
