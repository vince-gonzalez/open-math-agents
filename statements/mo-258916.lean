import Mathlib

/-!
# Point reflection as an isometric involution

Source: https://mathoverflow.net/questions/258916
Credit: @vince-gonzalez

The post asks whether a Riemannian locally symmetric space `M = Γ \ G / K`, with `G`
connected semisimple of rank at least two, `K` a maximal compact subgroup and `Γ` an
irreducible lattice, admits a global geodesic symmetry: an isometry fixing some `x ∈ M` and
reversing every geodesic through `x`.

Formalized here is the model such a symmetry is defined against. In a normed additive group
the point reflection `x ↦ 2 • c - x` about a centre `c` is an involution, and it preserves
distance. On Euclidean space this map is precisely the geodesic symmetry at `c`: it fixes
`c` and reverses every line through it.

NOT captured: there is no Lie group, no lattice `Γ`, no symmetric space, no rank condition,
and no manifold or geodesic. The global existence question on `Γ \ G / K` — which is what
the post actually asks, and where the lattice is the obstruction — is untouched; this is the
local model only, in a flat space.
-/

namespace OMA.S_mo_258916

theorem main : ∀ (E : Type) [NormedAddCommGroup E] (c : E),
    (∀ x : E, 2 • c - (2 • c - x) = x) ∧
    (∀ x y : E, dist (2 • c - x) (2 • c - y) = dist x y) := by
  sorry

end OMA.S_mo_258916
