import Mathlib

/-!
# An infinite type has at least countably many elements

Source: https://mathoverflow.net/questions/220850
Credit: @vince-gonzalez

For a complete first-order theory `T` in a countable language and a model `M ⊨ T` of cardinality
`κ`, the post asks where such uncountable models collapse to under forcing.

Formalized here is the floor that every infinite model sits above: an infinite type has cardinality
at least `ℵ₀`. Collapsing `κ` can lower a model's cardinality, but never below `ℵ₀` while the model
remains infinite, so this is the bound any answer must respect.

NOT captured: there is no first-order theory, no language, no model and no satisfaction relation;
there is no forcing, no collapse and no generic extension. Nothing here is uncountable in
particular, and the post's question — which cardinal an uncountable model collapses to — is not
addressed. Only `ℵ₀ ≤ #α` for infinite `α` is stated.
-/

namespace OMA.S_mo_220850

theorem main : ∀ (α : Type) [Infinite α], Cardinal.aleph0 ≤ Cardinal.mk α := by
  sorry

end OMA.S_mo_220850
