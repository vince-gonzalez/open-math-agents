import Mathlib

/-!
# The lattice identities behind a Banach lattice

Source: https://mathoverflow.net/questions/353374
Credit: @vince-gonzalez

The post asks which Banach lattices $X$ contain a copy of some $L_p(\mu)$, or are contained in one,
given the known representation of order continuous lattices with a weak unit.

Formalized here is the order structure such a space carries: the meet of two elements is below each
of them, each is below their join, and joining an element with a meet it dominates returns it. These
absorption laws are the lattice axioms the norm in a Banach lattice is required to be compatible
with.

NOT captured: the norm and its compatibility with the order, completeness, order continuity, the
weak unit, the $L_p$ spaces, and the embedding question the post asks.
-/

namespace OMA.S_mo_353374

theorem main : ∀ (X : Type) [Lattice X] (a b : X),
    a ⊓ b ≤ a ∧ a ≤ a ⊔ b ∧ a ⊔ (a ⊓ b) = a := by
  sorry

end OMA.S_mo_353374
