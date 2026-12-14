import Mathlib

/-!
The question asks for an effective lower bound for the class number `h` of `ℚ(μ_p)`. For the smallest
primes the class number is `1`: the rings of integers of `ℚ(ζ₃)` and `ℚ(ζ₅)` are principal ideal
domains. This file states those two cases.

Not stated here: any lower bound for `h` or `h⁻`, the factorisation `h = h⁺h⁻`, or any other prime.

Source: https://mathoverflow.net/questions/86990
-/

namespace OMA.S_mo_86990

theorem main :
    (∀ (K : Type) [Field K] [NumberField K] [IsCyclotomicExtension {3} ℚ K],
        IsPrincipalIdealRing (NumberField.RingOfIntegers K)) ∧
      ∀ (K : Type) [Field K] [NumberField K] [IsCyclotomicExtension {5} ℚ K],
        IsPrincipalIdealRing (NumberField.RingOfIntegers K) := by
  sorry

end OMA.S_mo_86990
