import Mathlib

/-!
The question asks whether the hypotenuse operation on the distance monoid of a Tarski plane is
associative in every Tarski plane. In the Euclidean plane over the reals, the hypotenuse of legs `a` and
`b` has length `√(a ^ 2 + b ^ 2)`, and this operation is associative. This file states that.

Not stated here: anything about Tarski planes other than the real Euclidean plane, or about the distance
monoid in general.

Source: https://mathoverflow.net/questions/438613
-/

namespace OMA.S_mo_438613

theorem main :
    ∀ a b c : ℝ,
      Real.sqrt ((Real.sqrt (a ^ 2 + b ^ 2)) ^ 2 + c ^ 2) =
        Real.sqrt (a ^ 2 + (Real.sqrt (b ^ 2 + c ^ 2)) ^ 2) := by
  sorry

end OMA.S_mo_438613
