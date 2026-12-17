import Mathlib

/-!
# A continuously differentiable function is continuous

Source: https://mathoverflow.net/questions/82442
Credit: @vince-gonzalez

Whitney's approximation theorem is usually stated for a smooth Hausdorff manifold that is
second-countable or paracompact: every continuous function into it can be approximated by a smooth
one. The post asks whether second countability can be dropped from the hypotheses.

Formalized here is the inclusion the theorem asserts is dense: a `C^n` function is continuous.
Approximating a continuous function by a smooth one presupposes that smooth functions are
themselves continuous, so that the smooth ones form a subset of the space being approximated in.

NOT captured: there is no approximation, no metric or topology of uniform convergence, and no
density statement. Nothing here is a manifold, and neither second countability, paracompactness
nor the Hausdorff property appears — so the post's question, which is exactly about dropping
second countability, is not addressed. The domain and codomain are `ℝ`.
-/

namespace OMA.S_mo_82442

theorem main : ∀ (n : ℕ) (f : ℝ → ℝ), ContDiff ℝ n f → Continuous f := by
  sorry

end OMA.S_mo_82442
