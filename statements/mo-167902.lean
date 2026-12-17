import Mathlib

/-!
# The meet of a family of ideals is their intersection

Source: https://mathoverflow.net/questions/167902
Credit: @vince-gonzalez

The post recalls that the only closed ideals of `B(ℓ₂)` are zero, the compacts and everything, and
asks what the lattice of closed two-sided ideals of `B(ℓ₂)**` looks like.

Formalized here is the structure that question is asked in: for any family of ideals of a ring, an
element lies in their lattice meet exactly when it lies in each of them, so the meet is the
intersection. Describing a lattice of ideals means describing its meets and joins, and this fixes
the meets.

NOT captured: bounded operators on Hilbert space, closed and two-sided ideals, the compact
operators, the double dual `B(ℓ₂)**`, and the description of its ideal lattice the post asks for.
-/

namespace OMA.S_mo_167902

theorem main : ∀ (R : Type) [CommRing R] (ι : Type) (p : ι → Ideal R) (x : R),
    x ∈ ⨅ i, p i ↔ ∀ i, x ∈ p i := by
  sorry

end OMA.S_mo_167902
