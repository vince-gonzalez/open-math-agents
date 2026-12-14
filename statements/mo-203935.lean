import Mathlib

/-!
The question asks how legitimate a law-of-large-numbers argument is when the "probability measure" is
complex valued, as in a path-integral computation in Polyakov's book. The classical result being
generalized is the strong law of large numbers: for pairwise independent, identically distributed,
integrable real random variables on a probability space, the sample means converge almost surely to the
mean. This file states that (Etemadi's pairwise form).

Not stated here: anything about complex-valued or signed measures, or the path-integral argument.

Source: https://mathoverflow.net/questions/203935
-/

namespace OMA.S_mo_203935

open MeasureTheory ProbabilityTheory Filter Topology in
theorem main :
    ∀ (Ω : Type) [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ] (X : ℕ → Ω → ℝ),
      Integrable (X 0) μ → Pairwise (fun i j => IndepFun (X i) (X j) μ) →
      (∀ i, IdentDistrib (X i) (X 0) μ μ) →
      ∀ᵐ ω ∂μ, Tendsto (fun n : ℕ => (n : ℝ)⁻¹ * ∑ i ∈ Finset.range n, X i ω) atTop
        (𝓝 (∫ ω, X 0 ω ∂μ)) := by
  sorry

end OMA.S_mo_203935
