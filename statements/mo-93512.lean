import Mathlib

/-!
# The identity is a left unit for multiplication

Source: https://mathoverflow.net/questions/93512
Credit: @vince-gonzalez

The post takes compact, connected, boundaryless, smooth oriented `n`-manifolds up to
orientation-preserving diffeomorphism and asks about the monoid structure that connected sum puts
on that class.

Formalized here is the monoid axiom that the sphere witnesses in that structure: the identity
element is a left unit. Connected sum with `S^n` returns the original manifold, which is the
statement that `S^n` is the identity of the monoid, and this is that axiom in the abstract.

NOT captured: there is no manifold, no orientation, no diffeomorphism and no connected sum; the
monoid here is an arbitrary one, and nothing identifies its unit with a sphere. The post's
question — what that monoid actually looks like, for instance whether it is cancellative or free —
is not addressed.
-/

namespace OMA.S_mo_93512

theorem main : ∀ (M : Type) [Monoid M] (a : M), 1 * a = a := by
  sorry

end OMA.S_mo_93512
