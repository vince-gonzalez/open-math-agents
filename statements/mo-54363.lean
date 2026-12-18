import Mathlib

/-!
# Lengths add under concatenation

Source: https://mathoverflow.net/questions/54363
Credit: @vince-gonzalez

For a based space `X` the James construction `J(X)` is built as the union of the powers
`X ∪ X^×2 ∪ X^×3 ∪ ⋯`, and the post asks about the derived dual of this construction.

Formalized here is the grading that stratification carries, in its combinatorial shadow: the length
of a concatenation is the sum of the lengths. `J(X)` is the free monoid on `X` with the basepoint
as unit, its word-length filtration is exactly this grading, and concatenation adding lengths is
what makes the filtration compatible with the multiplication.

NOT captured: there is nothing topological — no based space, no basepoint identification, no
quotient and no James construction itself. There is no suspension, no loop space, no James
splitting, and no dual of any kind, derived or otherwise. Only `List` concatenation is stated.
-/

namespace OMA.S_mo_54363

theorem main : ∀ (α : Type) (l1 l2 : List α),
    (l1 ++ l2).length = l1.length + l2.length := by
  sorry

end OMA.S_mo_54363
