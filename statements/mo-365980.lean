import Mathlib

/-!
# The kernel of a quotient map is the subgroup quotiented by

Source: https://mathoverflow.net/questions/365980
Credit: @vince-gonzalez

For a proper smooth curve `X` over a field `k` there is an exact sequence of profinite groups
`1 → π₁(X_k̄) → π₁(X) → G_k → 1`, and the post asks how the resulting outer Galois representation
relates to the Tate module of the Jacobian.

Formalized here is exactness at the middle term, in the form it takes for abstract groups: the
kernel of `G → G ⧸ N` is exactly `N`. That is what makes the geometric fundamental group the
kernel of the map to `G_k`, and hence what gives `G_k` its outer action on it by conjugation.

NOT captured: there is no curve, no scheme, no étale fundamental group and no Galois group;
nothing here is profinite or topological, and the outer action itself is not constructed. There
is no Jacobian, no Tate module and no comparison between the two — the post's actual question is
untouched.
-/

namespace OMA.S_mo_365980

theorem main : ∀ (G : Type) [Group G] (N : Subgroup G) [N.Normal],
    MonoidHom.ker (QuotientGroup.mk' N) = N := by
  sorry

end OMA.S_mo_365980
