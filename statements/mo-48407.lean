import Mathlib

/-!
# Membership in the fixed-point set

Source: https://mathoverflow.net/questions/48407
Credit: @vince-gonzalez

The post recalls that the `T`-equivariant K-group `K^T(X)` of coherent sheaves on a variety `X` is
isomorphic to `K^T(X^T)`, the K-group of the fixed-point locus, via the inclusion homomorphism, and
asks about the derived-category refinement of this statement.

Formalized here is the definition of the object that localization theorem is about: a point lies in
the fixed-point set of an action exactly when every group element fixes it. The locus `X^T` is cut
out by this condition, and the inclusion `X^T ↪ X` is the inclusion of this subset.

NOT captured: there is no torus, no variety, no coherent sheaf, no K-group and no derived category;
there is no localization theorem and no inclusion homomorphism on K-theory. The group and the set
acted on are arbitrary, and the post's question is untouched.
-/

namespace OMA.S_mo_48407

theorem main : ∀ (G M : Type) [Group G] [MulAction G M] (m : M),
    m ∈ MulAction.fixedPoints G M ↔ ∀ g : G, g • m = m := by
  sorry

end OMA.S_mo_48407
