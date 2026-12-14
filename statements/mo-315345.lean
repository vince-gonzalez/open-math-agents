import Mathlib

/-!
The question starts from the fact that the discriminant of a number field `K ≠ ℚ` is bounded below
(by Minkowski's geometry-of-numbers bound), so only finitely many fields lie below any discriminant
bound. The first case of that lower bound is Minkowski's theorem that `|d_K| > 1` for `K ≠ ℚ`; this
file states the form `|d_K| > 2` for every number field of degree greater than `1`.

Not stated here: the exponential lower bound in the degree, Hermite's finiteness theorem, or any
asymptotic for the number of fields with `|d_K| ≤ X`.

Source: https://mathoverflow.net/questions/315345
-/

namespace OMA.S_mo_315345

theorem main :
    ∀ (K : Type) [Field K] [NumberField K],
      1 < Module.finrank ℚ K → 2 < |NumberField.discr K| := by
  sorry

end OMA.S_mo_315345
