import Mathlib

/-!
# An intersection of half-spaces is convex

Source: https://mathoverflow.net/questions/335178
Credit: @vince-gonzalez

The post asks where the complexity of scissors congruence sits: given two bounded compact
convex integral polyhedra in `ℝⁿ`, each presented by polynomially many half-spaces with
polynomially many bits per coefficient and promised to be scissors congruent, how hard is it
to produce the dissection?

Formalized here is the fact that makes that presentation legitimate: an arbitrary
intersection of half-spaces `{x | f i x ≤ c i}`, for linear functionals `f i`, is convex. The
input format of the problem therefore describes convex sets by construction, and convexity
need not be checked.

NOT captured: there is no scissors congruence, no dissection, no Dehn invariant, and no
complexity class or algorithm. Nothing here is bounded, compact or integral, the coefficients
carry no bit-size bound, and the intersection is over an arbitrary index type rather than
polynomially many constraints. The post's question about hardness is untouched.
-/

namespace OMA.S_mo_335178

theorem main : ∀ (ι : Type) (f : ι → (EuclideanSpace ℝ (Fin 3)) →ₗ[ℝ] ℝ) (c : ι → ℝ),
    Convex ℝ (⋂ i, {x : EuclideanSpace ℝ (Fin 3) | f i x ≤ c i}) := by
  sorry

end OMA.S_mo_335178
