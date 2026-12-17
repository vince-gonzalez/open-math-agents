import Mathlib

/-!
# A power series is a unit exactly when its constant term is

Source: https://mathoverflow.net/questions/270682
Credit: @vince-gonzalez

The post wants unique representations for the elements of the affinoid algebra
`K⟨x, p⁻¹⟩ = K⟨x, y⟩/(p(x)y - 1)`, guided by the case `p = x` where elements are Laurent series.

Formalized here is the archetype of how invertibility is decided in a ring of series: a formal power
series over a commutative ring is a unit exactly when its constant coefficient is a unit. The
affinoid algebra in the post is built by inverting `p`, and in the model case `p = x` this is the
statement that fixes which series are invertible and so what a representation in powers of `p` can
look like.

NOT captured: complete algebraically closed non-Archimedean fields, the Gauss norm, convergence and
Tate algebras, the quotient by `p(x)y - 1`, and the uniqueness of the two-sided series
representation the post asks for.
-/

namespace OMA.S_mo_270682

theorem main : ∀ (R : Type) [CommRing R] (φ : PowerSeries R),
    IsUnit φ ↔ IsUnit (PowerSeries.constantCoeff φ) := by
  sorry

end OMA.S_mo_270682
