import Mathlib

/-!
# Tropical addition is idempotent

Source: https://mathoverflow.net/questions/72613
Credit: @vince-gonzalez

The post compares Mikhalkin's notion of tropical scheme, from his draft book on tropical geometry,
with Durov's, and asks how the two definitions relate.

Formalized here is the identity that makes the tropical semiring different from a ring, and which
both definitions must accommodate: tropical addition is idempotent, `x + x = x`. Tropical addition
is a minimum, so adding an element to itself changes nothing; this is why the tropical semiring has
no additive inverses and why "scheme" has to be redefined over it in the first place.

NOT captured: there is no scheme of either kind, no tropical variety, no valuation, no
semiring-scheme formalism and no comparison between Mikhalkin's and Durov's definitions. Only the
idempotence of addition in `Tropical R` is stated, and the post's question is not addressed.
-/

namespace OMA.S_mo_72613

theorem main : ∀ (R : Type) [LinearOrder R] (x : Tropical R), x + x = x := by
  sorry

end OMA.S_mo_72613
