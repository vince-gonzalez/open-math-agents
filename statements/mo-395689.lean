import Mathlib

/-!
The question asks for certificates that let one check a computed ideal class group of a number field
faster than recomputing it. The object being certified is finite: the ideal class group of the ring of
integers of every number field is a finite group. This file states that.

Not stated here: any algorithm, certificate, complexity bound, or dependence on GRH.

Source: https://mathoverflow.net/questions/395689
-/

namespace OMA.S_mo_395689

theorem main :
    ∀ (K : Type) [Field K] [NumberField K], Finite (ClassGroup (NumberField.RingOfIntegers K)) := by
  sorry

end OMA.S_mo_395689
