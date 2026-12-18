import Mathlib

/-!
# An equivalence relation is transitive

Source: https://mathoverflow.net/questions/215084
Credit: @vince-gonzalez

If two knots `K₁` and `K₂` in `S³` are smoothly concordant then for every rational `r` the
`r`-surgeries on them are homology cobordant, and the post asks about the converse direction.

Formalized here is the property both relations in that implication share: an equivalence relation is
transitive. Concordance of knots and homology cobordism of 3-manifolds are each equivalence
relations, and chaining them is what makes the implication composable across a sequence of knots.

NOT captured: there is no knot, no `S³`, no concordance, no surgery and no homology cobordism; the
relation here is an arbitrary `Setoid`, with no geometric content whatsoever. Neither direction of
the post's implication is proved, and the converse it asks about is untouched.
-/

namespace OMA.S_mo_215084

theorem main : ∀ (α : Type) (s : Setoid α) (a b c : α),
    s.r a b → s.r b c → s.r a c := by
  sorry

end OMA.S_mo_215084
