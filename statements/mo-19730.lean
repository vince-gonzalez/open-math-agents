import Mathlib

/-!
# Cardinality is additive over a disjoint union

Source: https://mathoverflow.net/questions/19730
Credit: @vince-gonzalez

The Poincaré–Hopf theorem computes the Euler characteristic as a sum of indices of the zeros of a
vector field on `TM`, and the post asks for a Mathai–Quillen style version for Chern classes.

Formalized here is the counting principle that such index formulas rest on: the number of elements
of a disjoint union is the sum of the numbers of elements. Poincaré–Hopf sums local indices over the
zero set by splitting it into disjoint pieces and adding their contributions, which is this
identity.

NOT captured: there is no manifold, no vector field, no zero set, no index and no Euler
characteristic; there is no Thom form, no Mathai–Quillen construction and no Chern class. The
counting here is of elements of finite types, with no multiplicity or sign, and the post's question
is untouched.
-/

namespace OMA.S_mo_19730

theorem main : ∀ (α β : Type) [Fintype α] [Fintype β],
    Fintype.card (α ⊕ β) = Fintype.card α + Fintype.card β := by
  sorry

end OMA.S_mo_19730
