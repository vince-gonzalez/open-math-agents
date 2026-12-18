import Mathlib

/-!
# A function on a disjoint union restricts to each side

Source: https://mathoverflow.net/questions/315927
Credit: @vince-gonzalez

From a planar graph `Γ` with an integer-valued weight function `d : E(Γ) ⊔ V(Γ) → ℤ` one can build a
3-manifold, and the post asks which 3-manifolds arise this way.

Formalized here is how such a weight function is read: a function defined on a disjoint union
restricts on the left summand to the function given there. The weights `d` are given separately on
edges and on vertices, and the presentation uses each part where it applies — recovering the edge
weights from `d` is this computation.

NOT captured: there is no graph, no planarity, no edge or vertex set, and no 3-manifold; there is
no surgery description, no framing and no construction of any kind. The weights here are valued in
an arbitrary type rather than `ℤ`, and the post's classification question is untouched.
-/

namespace OMA.S_mo_315927

theorem main : ∀ (E V W : Type) (f : E → W) (g : V → W) (e : E),
    Sum.elim f g (Sum.inl e) = f e := by
  sorry

end OMA.S_mo_315927
