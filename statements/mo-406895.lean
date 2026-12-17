import Mathlib

/-!
# Isometries of a metric space: distance, composition, inverse

Source: https://mathoverflow.net/questions/406895
Credit: @vince-gonzalez

The post asks about the maximal symmetry of complete metrics on a manifold, comparing the isometry
groups of two complete metrics compatible with the same topology.

Formalized here is the structure that makes "isometry group" meaningful for a metric space: an
isometric equivalence preserves distance, a composite of two of them preserves distance, and the
inverse undoes it. These are the group axioms in the form the question needs them.

NOT captured: manifolds, completeness, compatibility of two metrics on one space, the comparison of
their isometry groups, and the maximality question the post asks.
-/

namespace OMA.S_mo_406895

theorem main : ∀ (X : Type) [MetricSpace X] (e f : X ≃ᵢ X) (x y : X),
    dist (e x) (e y) = dist x y ∧ dist ((e.trans f) x) ((e.trans f) y) = dist x y ∧
      e.symm (e x) = x := by
  sorry

end OMA.S_mo_406895
