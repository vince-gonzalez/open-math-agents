import Mathlib

/-!
# A minimal polynomial is irreducible

Source: https://mathoverflow.net/questions/283719
Credit: @vince-gonzalez

The post looks at the minimal polynomials of an eta quotient evaluated at `i/(2p)` for odd primes
`p`, observes simple patterns in them, and asks whether such patterns are to be expected.

Formalized here is the property that makes those polynomials objects to find patterns in: the
minimal polynomial of an element integral over a field is irreducible. Irreducibility is what makes
the minimal polynomial unique, so that its degree and coefficients are invariants of the number
rather than artifacts of a choice.

NOT captured: the Dedekind eta function and the quotient `f`, the normalizing constant, evaluation
at `i/(2p)`, complex multiplication and class field theory, and the explanation of the patterns the
post asks for.
-/

namespace OMA.S_mo_283719

theorem main : ∀ (A B : Type) [Field A] [Ring B] [IsDomain B] [Algebra A B] (x : B),
    IsIntegral A x → Irreducible (minpoly A x) := by
  sorry

end OMA.S_mo_283719
