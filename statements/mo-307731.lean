import Mathlib

/-!
# Spheres are null sets

Source: https://mathoverflow.net/questions/307731
Credit: @vince-gonzalez

The post asks how the constant in the trace theorem for a ball of radius `R` scales with `R`,
guessing that it grows like the area of the boundary.

Formalized here is the fact that makes a trace operator necessary rather than optional: a sphere
has measure zero for a Haar measure on a finite dimensional space. The boundary of the ball is null
for the measure in which `W^(k,p)` is defined, so restriction to it is not determined by the
function's pointwise values and has to be given by a continuous operator, whose norm is the
constant the post is asking about.

NOT captured: Sobolev spaces `W^(k,p)` and their norms, the trace operator itself, the dependence of
the constant on `R`, the surface measure on the boundary, and the scaling `R^(n-1)` the post
suspects.
-/

namespace OMA.S_mo_307731

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E]
    [BorelSpace E] [FiniteDimensional ℝ E] [Nontrivial E]
    (μ : MeasureTheory.Measure E) [μ.IsAddHaarMeasure] (x : E) (r : ℝ),
    μ (Metric.sphere x r) = 0 := by
  sorry

end OMA.S_mo_307731
