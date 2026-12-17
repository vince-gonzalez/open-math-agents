import Mathlib

/-!
# The identity fixes every point of a group action

Source: https://mathoverflow.net/questions/504531
Credit: @vince-gonzalez

For a closed manifold `M` acted on by a compact Lie group `G`, the post asks for a Morse-theoretic
way to understand the topology of the quotient `M/G`, and in particular to compute its singular
homology.

Formalized here is the first fact about such an action: the identity element stabilizes every
point, so every stabilizer subgroup is nontrivial as a subgroup and every orbit is well defined.
The orbit structure that `M/G` is assembled from rests on this.

NOT captured: there is no manifold, no compactness, no smooth or Lie structure, and no topology on
`G` at all — the group here is an arbitrary group acting on an arbitrary type. There is no
quotient `M/G`, no Morse function, no critical point and no homology computation. The post's
question is not addressed.
-/

namespace OMA.S_mo_504531

theorem main : ∀ (G M : Type) [Group G] [MulAction G M] (m : M),
    (1 : G) ∈ MulAction.stabilizer G m := by
  sorry

end OMA.S_mo_504531
