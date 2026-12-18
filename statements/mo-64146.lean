import Mathlib

/-!
# An automorphism composed with its inverse is the identity

Source: https://mathoverflow.net/questions/64146
Credit: @vince-gonzalez

In *Esquisse d'un programme* Grothendieck conjectures a description of the absolute Galois group via
the Grothendieck–Teichmüller group `GRT`, and the post asks about the conjecture's content.

Formalized here is the group law on the object `GRT` is an instance of: an automorphism composed
with its inverse is the identity. `GRT` is defined as a group of automorphisms, and the conjecture
compares it with another automorphism group, so invertibility of its elements is the structure both
sides carry.

NOT captured: there is no absolute Galois group, no `GRT`, no braided monoidal category, no
associator and no Drinfeld relation; the group here is the automorphism group of an arbitrary
group, with nothing tying it to Grothendieck's construction. The conjecture is not stated, let
alone proved.
-/

namespace OMA.S_mo_64146

theorem main : ∀ (G : Type) [Group G] (f : MulAut G), f * f⁻¹ = 1 := by
  sorry

end OMA.S_mo_64146
