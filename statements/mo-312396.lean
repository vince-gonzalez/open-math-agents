import Mathlib

/-!
# A representation sends the identity to the identity

Source: https://mathoverflow.net/questions/312396
Credit: @vince-gonzalez

For a finite group `G`, the representation ring `R_ℂ(G)` is identified with the equivariant K-theory
`KU⁰_G(∗)` of a point, and the post asks what the Chern character of a representation becomes under
that identification.

Formalized here is the fact that makes a representation a homomorphism at all: it carries the
identity of `G` to the identity operator. The character of a representation evaluated at `1` is the
dimension of the underlying space precisely because of this, and the Chern character's degree-zero
part is built from that value.

NOT captured: there is no finiteness hypothesis on `G`, no representation ring, no equivariant
K-theory and no point space. There is no character, no Chern character and no comparison between
them — the post's question is not addressed. Only `ρ 1 = 1` is stated.
-/

namespace OMA.S_mo_312396

theorem main : ∀ (G V : Type) [Group G] [AddCommGroup V] [Module ℂ V]
    (ρ : Representation ℂ G V), ρ 1 = 1 := by
  sorry

end OMA.S_mo_312396
