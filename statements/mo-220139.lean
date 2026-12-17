import Mathlib

/-!
# An isometry is injective

Source: https://mathoverflow.net/questions/220139
Credit: @vince-gonzalez

The post asks when a Riemannian manifold with a group of isometries admits an isometric embedding
into a Hilbert space that intertwines the action with a representation of the group, noting the
compact case is classical.

Formalized here is the part of "isometric embedding" that the isometry condition already gives: a
distance preserving map is injective. The embedding the post asks for has to be injective to be an
embedding at all, and no separate argument is needed for that.

NOT captured: Riemannian manifolds and their metrics, groups of isometries and noncompactness,
Hilbert spaces, the representation `ρ` and the equivariance condition, and the existence question
the post asks.
-/

namespace OMA.S_mo_220139

theorem main : ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    Isometry f → Function.Injective f := by
  sorry

end OMA.S_mo_220139
