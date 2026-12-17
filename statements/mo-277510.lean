import Mathlib

/-!
# Existence of barycenter

Source: https://mathoverflow.net/questions/277510
Credit: @vince-gonzalez

For a metric space $(X,d)$ and a Borel probability measure $\mu$ on $X$, the post defines a
*barycenter* of $\mu$ -- also called a centre of mass, a Frechet mean or a Karcher mean -- as a
minimizer of the energy
$$f(x) = \frac{1}{2}\int_X d(x,y)^2 \, d\mu(y).$$
The post records that in general neither existence nor uniqueness of barycenters holds, that
uniqueness does hold whenever this energy is strictly convex, and then asks whether existence holds
when $X$ is a possibly incomplete, simply connected, uniquely geodesic Riemannian manifold of
negative sectional curvature.

Formalized here are the two standard facts about that energy which the post itself states, and only
those: a minimizer over a set is unique wherever the energy is strictly convex on it, and a
minimizer exists over a nonempty compact set on which the energy is continuous. The open question of
the post -- existence on the incomplete negatively curved manifolds, where compactness is exactly
what is unavailable -- is NOT captured by this statement.
-/

namespace OMA.S_mo_277510

open MeasureTheory

/-- The barycentre energy of a measure `mu`, that is `x ↦ (1/2) * ∫ d(x,y)^2 dmu y`. A barycenter
of `mu` is by definition a minimizer of this function. -/
noncomputable def energy {X : Type} [MetricSpace X] [MeasurableSpace X]
    (mu : Measure X) (x : X) : ℝ :=
  (1 / 2 : ℝ) * ∫ y, dist x y ^ 2 ∂mu

theorem main : ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] [MeasurableSpace V]
    (mu : Measure V) (s : Set V),
    (∀ x y : V, StrictConvexOn ℝ s (energy mu) → IsMinOn (energy mu) s x →
        IsMinOn (energy mu) s y → x ∈ s → y ∈ s → x = y) ∧
      (IsCompact s → s.Nonempty → ContinuousOn (energy mu) s →
        ∃ x ∈ s, IsMinOn (energy mu) s x) := by
  sorry

end OMA.S_mo_277510
