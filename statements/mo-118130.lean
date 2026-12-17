import Mathlib

/-!
# Vanishing of the integral of a nonnegative function

Source: https://mathoverflow.net/questions/118130
Credit: @vince-gonzalez

The post recalls the Kazdan–Warner theorem — a compact orientable surface admits a metric
whose Gaussian curvature is a prescribed `f` whenever `f` agrees in sign with the Euler
characteristic somewhere — and asks what is known in higher dimensions, where the
prescribed-curvature problem becomes a semilinear elliptic PDE.

Formalized here is the sign-and-vanishing criterion such arguments rest on: for a
nonnegative integrable `f`, the integral `∫ x, f x ∂μ` vanishes exactly when `f` is zero
almost everywhere. It is the step that converts "the curvature integral vanishes" into
"the curvature vanishes pointwise".

NOT captured: no manifold, no metric, no Gaussian or scalar curvature, no Euler
characteristic, no Gauss–Bonnet, and no PDE. The higher-dimensional prescribed-curvature
question the post asks about is not addressed; only the measure-theoretic lemma is.
-/

namespace OMA.S_mo_118130

theorem main : ∀ (α : Type) [MeasurableSpace α] (μ : MeasureTheory.Measure α) (f : α → ℝ),
    0 ≤ f → MeasureTheory.Integrable f μ → ((∫ x, f x ∂μ) = 0 ↔ f =ᵐ[μ] 0) := by
  sorry

end OMA.S_mo_118130
