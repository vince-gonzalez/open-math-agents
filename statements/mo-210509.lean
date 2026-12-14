import Mathlib

/-!
The question asks for effective (explicit) irrationality-measure bounds for `π`, i.e. bounds
`|π - p/q| > q^(-μ)` valid for all `q` beyond an explicit threshold. Any such bound presupposes that
`π` is irrational. This file states that fact.

Not stated here: any irrationality measure for `π` (Mahler, Hata or Salikhov), or any explicit threshold.

Source: https://mathoverflow.net/questions/210509
-/

namespace OMA.S_mo_210509

theorem main : Irrational Real.pi := by
  sorry

end OMA.S_mo_210509
