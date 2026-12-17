import Mathlib

/-!
# An algebra automorphism fixes the base pointwise

Source: https://mathoverflow.net/questions/148998
Credit: @vince-gonzalez

The post wants to conclude that a function field of genus at least two over `ℚ` has trivial
automorphism group from the fact that its mod `p` reduction does, and asks under what extra
conditions that works.

Formalized here is the defining condition of the groups being compared: an automorphism of an
algebra over a base field restricts to the identity on that base. The automorphism group of a
function field over its field of constants consists exactly of such maps, so both the group upstairs
and the group downstairs are groups of base-fixing automorphisms.

NOT captured: function fields and their genus, the defining equation `f(x,y) = 0`, reduction mod
`p`, good reduction, the comparison of the two automorphism groups, and the extra conditions the
post asks for.
-/

namespace OMA.S_mo_148998

theorem main : ∀ (F K : Type) [Field F] [Field K] [Algebra F K] (σ : K ≃ₐ[F] K) (a : F),
    σ (algebraMap F K a) = algebraMap F K a := by
  sorry

end OMA.S_mo_148998
