import Mathlib

/-!
# The algebraic closure of a rational function field is algebraically closed

Source: https://mathoverflow.net/questions/206362
Credit: @vince-gonzalez

The post recalls the Puiseux description of the algebraic closure of `ℂ(X)` as the algebraic
elements of `⋃ₙ ℂ((X^(1/n)))`, and asks for a direct description of that field and for its Galois
group over `ℂ(X)`.

Formalized here is what makes the object in those questions well defined: the algebraic closure of
the field of rational functions over a field is algebraically closed. Any description of it, Puiseux
series or otherwise, is a description of this field, which is determined up to isomorphism by that
property.

NOT captured: Puiseux series and the fields `ℂ((X^(1/n)))`, the specific base field `ℂ`, a direct
description of the closure, and the Galois group the post asks for.
-/

namespace OMA.S_mo_206362

theorem main : ∀ (K : Type) [Field K], IsAlgClosed (AlgebraicClosure (RatFunc K)) := by
  sorry

end OMA.S_mo_206362
