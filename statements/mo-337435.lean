import Mathlib

/-!
# A smooth bump function is identically one on its inner ball

Source: https://mathoverflow.net/questions/337435
Credit: @vince-gonzalez

Grisvard's Theorem 1.4.2.1 gives density of `C_c^∞(Ω̄)` in `W^{s,p}(Ω)` for `Ω` with continuous
boundary, and the post is looking for the suitable cut-off function used in the proof of the
companion Theorem 1.4.2.4.

Formalized here is the defining property such a cut-off has to have: a smooth bump function
takes the value `1` throughout its inner ball. That is what lets it be inserted into an integral
without changing the function on the region of interest, while still being compactly supported
further out.

NOT captured: there is no Sobolev space, no `W^{s,p}`, no density statement, no domain `Ω` and no
boundary regularity. Only the inner-ball value is formalized — not smoothness, not the support
bound, not the values in the transition annulus, and not any of the estimates the cut-off is used
to prove.
-/

namespace OMA.S_mo_337435

theorem main : ∀ (f : ContDiffBump (0 : ℝ)) (x : ℝ), |x| ≤ f.rIn → f x = 1 := by
  sorry

end OMA.S_mo_337435
