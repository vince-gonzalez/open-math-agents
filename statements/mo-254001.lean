import Mathlib

/-!
# The inclusion of a subgroup has image exactly that subgroup

Source: https://mathoverflow.net/questions/254001
Credit: @vince-gonzalez

With `Y` the spectrum of a complete local Noetherian ring and `f : X → Y` proper with
geometrically connected reduced fibres, topological invariance of the étale site yields two
exact sequences of étale fundamental groups and a specialization homomorphism between the
fibres over a geometric point `y₁` and its specialization `y₀`. The post asks what remains of
this in the topological setting and when `f` is neither smooth nor proper.

Formalized here is exactness at the left-hand term of such a sequence, in the only place it
is a statement about groups rather than about geometry: the inclusion `H → G` of a subgroup
has range exactly `H`. In `1 → H → G → G/H → 1` this is what says the first map is injective
with image the kernel of the second.

NOT captured: there is no scheme, no étale site, no fundamental group, and no specialization
map. Properness, smoothness, geometric connectedness and reducedness of the fibres do not
appear, nor does the profinite topology these groups carry. The post's actual question —
whether specialization behaves in the nonsmooth or nonproper case — is untouched.
-/

namespace OMA.S_mo_254001

theorem main : ∀ (G : Type) [Group G] (H : Subgroup G), H.subtype.range = H := by
  sorry

end OMA.S_mo_254001
