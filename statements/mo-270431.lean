import Mathlib

/-!
# The kernel of the quotient map is the submodule quotiented by

Source: https://mathoverflow.net/questions/270431
Credit: @vince-gonzalez

For an analytic linear differential operator `P` on an interval `X = (a,b)`, the post considers the
`D`-module `M = D_X / D_X · P` and asks what a Green's function for `P` is in that language.

Formalized here is the structure of such a presentation: the kernel of the quotient map onto
`M / p` is exactly `p`. The module `D_X / D_X·P` presents solutions of `P u = 0` precisely because
the operators killed in the quotient are exactly the multiples of `P`, which is this identity.

NOT captured: there is no differential operator, no Weyl algebra `D_X`, no analyticity, no interval
and no `D`-module; the module here is over an arbitrary ring. There is no Green's function, no
fundamental solution and no distribution, so the post's question is not addressed.
-/

namespace OMA.S_mo_270431

theorem main : ∀ (R M : Type) [Ring R] [AddCommGroup M] [Module R M] (p : Submodule R M),
    LinearMap.ker p.mkQ = p := by
  sorry

end OMA.S_mo_270431
