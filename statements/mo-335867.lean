import Mathlib

/-!
# Linearity of the integral of vector-valued functions

Source: https://mathoverflow.net/questions/335867
Credit: @vince-gonzalez

The post asks whether there is a general theory of integration for functions valued in a
topological vector space that is not assumed locally convex.

Formalized here is the case that theory has to extend, and the two properties any such integral is
required to have: for functions valued in a Banach space, the Bochner integral of a sum of
integrable functions is the sum of the integrals, and it commutes with scalar multiplication.

NOT captured: the non-locally-convex setting, which is the whole point of the question. Mathlib's
integral is built for Banach spaces, so local convexity is assumed here rather than dropped.
-/

namespace OMA.S_mo_335867

theorem main : ∀ (α E : Type) [MeasurableSpace α] (mu : MeasureTheory.Measure α)
    [NormedAddCommGroup E] [NormedSpace ℝ E] (f g : α → E),
    MeasureTheory.Integrable f mu → MeasureTheory.Integrable g mu →
      ((∫ x, (f x + g x) ∂mu) = (∫ x, f x ∂mu) + (∫ x, g x ∂mu)) ∧
        ∀ c : ℝ, (∫ x, c • f x ∂mu) = c • (∫ x, f x ∂mu) := by
  sorry

end OMA.S_mo_335867
