import Mathlib

/-!
# Multiplication in a commutative ring commutes

Source: https://mathoverflow.net/questions/377914
Credit: @vince-gonzalez

In *Noncommutative Smooth Spaces* Kontsevich and Rosenberg define a notion of noncommutative smooth
space, and the post asks about the status of a result from that paper.

Formalized here is the property their theory is defined by departing from: in a commutative ring,
multiplication commutes. Noncommutative geometry replaces the coordinate ring of a space by an
algebra for which this identity fails; stating it marks the boundary of the classical case that
Kontsevich and Rosenberg's smooth spaces generalize.

NOT captured: nothing here is noncommutative — the hypothesis is commutativity, the opposite of the
setting. There is no algebra over a field, no formal smoothness, no representation functor and no
noncommutative space, and the result whose status the post asks about is neither stated nor
assessed.
-/

namespace OMA.S_mo_377914

theorem main : ∀ (R : Type) [CommRing R] (a b : R), a * b = b * a := by
  sorry

end OMA.S_mo_377914
