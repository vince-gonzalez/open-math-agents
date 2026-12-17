import Mathlib

/-!
# The Hilbert basis theorem in several variables

Source: https://mathoverflow.net/questions/286210
Credit: @vince-gonzalez

The post builds ideals `I_s` from resultants of a parametrized polynomial and its higher
derivatives, and reports experimental patterns in their Gröbner bases under the graded reverse
lexicographic order.

Formalized here is the theorem that makes those computations finite: a polynomial ring in finitely
many variables over a Noetherian ring is Noetherian. Each `I_s` is therefore finitely generated,
and it is this ascending chain condition that makes Buchberger's algorithm terminate and a Gröbner
basis exist to find patterns in.

NOT captured: resultants, the specific polynomial `f` and its derivatives, the ideals `I_s`, the
graded reverse lexicographic order, monomial ideals, initial ideals, and the experimental patterns
the post asks about.
-/

namespace OMA.S_mo_286210

theorem main : ∀ (σ R : Type) [Finite σ] [CommRing R] [IsNoetherianRing R],
    IsNoetherianRing (MvPolynomial σ R) := by
  sorry

end OMA.S_mo_286210
