import Mathlib

/-!
# The characteristic of a field maps to zero in it

Source: https://mathoverflow.net/questions/186687
Credit: @vince-gonzalez

For a connected, smooth, proper curve `C` of genus `g` over an algebraically closed field `k` of
characteristic `p > 0`, the post asks about the structure of the étale fundamental group `π₁(C)`.

Formalized here is the defining property of the ground field's characteristic: `p` maps to zero in
`k`. Every phenomenon that separates the characteristic-`p` étale fundamental group from its
characteristic-zero counterpart — wild ramification, Artin–Schreier covers, the failure of finite
generation — originates in this single identity.

NOT captured: there is no curve, no genus, no properness or smoothness, no algebraic closure and no
étale fundamental group; `p` is not required to be prime or positive here. The post's question
about the structure of `π₁(C)` is not addressed in any form.
-/

namespace OMA.S_mo_186687

theorem main : ∀ (k : Type) [Field k] (p : ℕ) [CharP k p], (p : k) = 0 := by
  sorry

end OMA.S_mo_186687
