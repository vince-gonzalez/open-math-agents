import Mathlib

/-!
The question asks whether the theorem of Kaplansky's paper "Projective modules" on direct summands of
direct sums of countably generated modules needs the full Axiom of Choice. The main application in that
paper is that projective modules over a local ring are free. This file states the finitely generated
case of that application: a finitely generated projective module over a commutative local ring is free.

Not stated here: the countably-generated summand theorem, the infinitely generated case, or anything
about which choice principles these results need.

Source: https://mathoverflow.net/questions/107819
-/

namespace OMA.S_mo_107819

theorem main :
    ∀ (R : Type) [CommRing R] [IsLocalRing R] (P : Type) [AddCommGroup P] [Module R P]
      [Module.Finite R P] [Module.Projective R P], Module.Free R P := by
  sorry

end OMA.S_mo_107819
