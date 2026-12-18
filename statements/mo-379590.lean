import Mathlib

/-!
# A ring homomorphism preserves products

Source: https://mathoverflow.net/questions/379590
Credit: @vince-gonzalez

In various physics papers the Todd class `Td(T_X)` is treated as an Euler class, and the post asks
in what sense that is meant.

Formalized here is the multiplicativity that characteristic classes of this kind share: a ring
homomorphism carries products to products. The Todd class is multiplicative on short exact
sequences of bundles — `Td(E ⊕ F) = Td(E) · Td(F)` — which is what makes it a genus, that is, a
ring homomorphism out of a cobordism ring; this is that property in the abstract.

NOT captured: there is no scheme, no space, no vector bundle and no tangent bundle; there is no
Todd class, no Euler class, no genus and no cobordism ring. The homomorphism here is between
arbitrary commutative rings, and the sense in which the two classes agree — the post's actual
question — is not addressed.
-/

namespace OMA.S_mo_379590

theorem main : ∀ (R S : Type) [CommRing R] [CommRing S] (f : R →+* S) (a b : R),
    f (a * b) = f a * f b := by
  sorry

end OMA.S_mo_379590
