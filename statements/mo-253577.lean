import Mathlib

/-!
# The imaginary unit squares to minus one

Source: https://mathoverflow.net/questions/253577
Credit: @vince-gonzalez

Atiyah posted a preprint arguing that `S⁶` admits no complex structure, and the post asks about the
topological input it relies on.

Formalized here is the algebraic condition a complex structure must satisfy: `i² = -1`. An almost
complex structure on a manifold is an endomorphism `J` of its tangent bundle with `J² = -1`, which
is what makes each tangent space a complex vector space; the question of whether `S⁶` carries an
integrable one is a question about such a `J`.

NOT captured: there is no sphere, no manifold, no tangent bundle and no almost complex structure —
nothing here is an endomorphism `J`, only the scalar `Complex.I`. There is no integrability, no
Nijenhuis tensor, and no argument for or against existence on `S⁶`. Atiyah's claim is in no part
addressed.
-/

namespace OMA.S_mo_253577

theorem main : (Complex.I) ^ 2 = -1 := by
  sorry

end OMA.S_mo_253577
