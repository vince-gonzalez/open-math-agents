import Mathlib

/-!
# The terms of a summable series tend to zero

Source: https://mathoverflow.net/questions/437858
Credit: @vince-gonzalez

The Riemann series theorem says a conditionally convergent real series can be rearranged to
converge to any prescribed value. The post asks which weaker forms of it survive in constructive
mathematics, where the classical proof's case analysis is unavailable.

Formalized here is the part of the hypothesis that is unconditional: if a series is summable then
its terms tend to zero. Conditional convergence requires convergence of the series, so the terms
of any series the theorem speaks about go to zero — this is the consequence that no constructive
weakening touches.

NOT captured: there is no rearrangement, no permutation of ℕ, and no prescribed target value.
Conditional convergence is not formulated — summability here is unconditional, which is the
stronger hypothesis — and nothing is constructive: this is a classical proof in Lean's ambient
logic. The post's question about which weakenings are constructively valid is untouched.
-/

namespace OMA.S_mo_437858

theorem main : ∀ (f : ℕ → ℝ), Summable f → Filter.Tendsto f Filter.atTop (nhds 0) := by
  sorry

end OMA.S_mo_437858
