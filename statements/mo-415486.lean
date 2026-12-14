import Mathlib

/-!
The question asks for an overview of the implications between properties a (finite) lattice can
have, such as semidistributivity and congruence uniformity. The most basic implication in that poset
of properties is that every distributive lattice is modular. This file states it.

Not stated here: semidistributivity, congruence uniformity, or any other implication between lattice
properties.

Source: https://mathoverflow.net/questions/415486
-/

namespace OMA.S_mo_415486

theorem main : ∀ (L : Type) [DistribLattice L], IsModularLattice L := by
  sorry

end OMA.S_mo_415486
