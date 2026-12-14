import Mathlib

/-!
The question builds fields from subsets of `ℂ` by alternately taking generated subfields and algebraic
closures, and asks whether iterating such constructions (as with periods) gives a hierarchy. The
algebraic-closure step never leaves `ℂ` because `ℂ` itself is algebraically closed (the fundamental
theorem of algebra). This file states that.

Not stated here: anything about periods, the proposed hierarchy, or whether it stabilises.

Source: https://mathoverflow.net/questions/435350
-/

namespace OMA.S_mo_435350

theorem main : IsAlgClosed ℂ := by
  sorry

end OMA.S_mo_435350
