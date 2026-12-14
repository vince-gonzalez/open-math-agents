import Mathlib

/-!
The question recalls the Borel-Quillen description of the K-groups of a ring of integers `𝓞_K`,
starting from `K_0(𝓞_K) = ℤ ⊕ Cl(𝓞_K)` and `K_1(𝓞_K) = 𝓞_K^×`. The finiteness statements behind these
two entries are classical: the class group of `𝓞_K` is finite, and the unit group `𝓞_K^×` is finitely
generated (Dirichlet's unit theorem). This file states both, for every number field `K`.

Not stated here: the identification of `K_0` and `K_1`, the higher K-groups, or the ranks `d_n`.

Source: https://mathoverflow.net/questions/70217
-/

namespace OMA.S_mo_70217

theorem main :
    ∀ (K : Type) [Field K] [NumberField K],
      Finite (ClassGroup (NumberField.RingOfIntegers K)) ∧
        Monoid.FG (NumberField.RingOfIntegers K)ˣ := by
  sorry

end OMA.S_mo_70217
