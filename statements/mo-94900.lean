import Mathlib

/-!
# `ℵ₀` is a regular cardinal

Source: https://mathoverflow.net/questions/94900
Credit: @vince-gonzalez

While reading about proper forcing, the post asks about supercompact and Reinhardt cardinals in the
absence of the axiom of choice, starting from the definition of a supercompact cardinal `κ`.

Formalized here is the regularity property that the large-cardinal hierarchy is measured against:
`ℵ₀` is regular, that is, it is not the supremum of fewer than `ℵ₀` smaller cardinals. Supercompact
and Reinhardt cardinals are required to be regular, and `ℵ₀` is the base case of that condition.

NOT captured: there is no supercompact cardinal, no Reinhardt cardinal, no elementary embedding
and no forcing; nothing is said about choice or its failure, and the proof here is carried out in
Lean's ambient classical logic. The post's question is not addressed in any part.
-/

namespace OMA.S_mo_94900

theorem main : Cardinal.IsRegular Cardinal.aleph0 := by
  sorry

end OMA.S_mo_94900
