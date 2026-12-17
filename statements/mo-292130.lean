import Mathlib

/-!
# Nonzero primes are maximal in dimension one

Source: https://mathoverflow.net/questions/292130
Credit: @vince-gonzalez

The post counts the elements of the ring of integers of a number field with all archimedean
absolute values at most `X` that generate a prime ideal, and asks for the asymptotics of that count.

Formalized here is what "generates a prime ideal" means in such a ring: in a ring of Krull dimension
at most one, which a Dedekind domain and so a ring of integers is, every nonzero prime ideal is
maximal. The elements the post counts therefore generate maximal ideals, and the count is a count of
the principal primes among the places of the field.

NOT captured: number fields and their embeddings, the `‖·‖_∞` norm and the counting region, rings of
integers specifically, the counting function `π_K(X)`, and the asymptotic formula the post asks for.
-/

namespace OMA.S_mo_292130

theorem main : ∀ (R : Type) [CommRing R] [Ring.DimensionLEOne R] (p : Ideal R),
    p.IsPrime → p ≠ ⊥ → p.IsMaximal := by
  sorry

end OMA.S_mo_292130
