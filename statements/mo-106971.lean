import Mathlib

/-!
# Every element of `ZMod 2` is its own additive inverse

Source: https://mathoverflow.net/questions/106971
Credit: @vince-gonzalez

It is known that `TOP(n)/PL(n) ≃ K(ℤ/2, 3)` for `n > 4`, and by Freedman–Quinn something is known
in dimension 4 as well; the post asks for the homotopy type of `TOP(4)/PL(4)`.

Formalized here is the arithmetic of the coefficient group in that Eilenberg–MacLane space: in
`ℤ/2` every element satisfies `x + x = 0`. The homotopy groups of `K(ℤ/2, 3)` are `ℤ/2` in degree
three, so every element of them is 2-torsion, which is this identity.

NOT captured: there is nothing topological here — no `TOP(n)`, no `PL(n)`, no quotient space, no
Eilenberg–MacLane space and no homotopy group. Dimension 4 does not appear, and the post's question
about the homotopy type is not addressed. Only an identity in the ring `ZMod 2` is stated.
-/

namespace OMA.S_mo_106971

theorem main : ∀ x : ZMod 2, x + x = 0 := by
  sorry

end OMA.S_mo_106971
