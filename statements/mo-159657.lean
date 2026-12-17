import Mathlib

/-!
# A discrete valuation ring is a Noetherian principal ideal ring

Source: https://mathoverflow.net/questions/159657
Credit: @vince-gonzalez

The post asks how tall a lattice over a complete discrete valuation ring can be, for finitely
generated free modules over the group ring of a finite group.

Formalized here are the properties of the base ring those lattices live over: a discrete valuation
ring is a principal ideal ring and is Noetherian. Together these are what make finitely generated
modules over it decompose, which is the starting point for any height computation.

NOT captured: completeness of the valuation ring, the group ring, the trace condition defining the
lattices in the post, and the question of how tall such a lattice can be.
-/

namespace OMA.S_mo_159657

theorem main : ∀ (R : Type) [CommRing R] [IsDomain R] [IsDiscreteValuationRing R],
    IsPrincipalIdealRing R ∧ IsNoetherianRing R := by
  sorry

end OMA.S_mo_159657
