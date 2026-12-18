import Mathlib

/-!
# The ring of integers of a number field is an integral domain

Source: https://mathoverflow.net/questions/70217
Credit: @vince-gonzalez

From the work of Borel and Quillen there is a connection between the K-theory of the ring of
integers `𝒪_K` of a number field `K` and the arithmetic of `K`, and the post asks what that
connection yields.

Formalized here is the basic structure of the ring those K-groups are taken of: `𝒪_K` is an
integral domain. `K_0(𝒪_K)` and the higher groups are defined for this ring, and its being a
domain — indeed a Dedekind domain — is what makes the class group and unit group that the K-theory
computes available at all.

NOT captured: there is no K-theory, no `K_n`, no regulator, no class group and no unit group; no
result of Borel or Quillen is stated, and nothing connects the ring to the arithmetic of `K`. Only
that `𝒪_K` has no zero divisors and is nontrivial is asserted.
-/

namespace OMA.S_mo_70217

theorem main : ∀ (K : Type) [Field K] [NumberField K],
    IsDomain (NumberField.RingOfIntegers K) := by
  sorry

end OMA.S_mo_70217
