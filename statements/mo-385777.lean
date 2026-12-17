import Mathlib

/-!
# A continuous linear functional is bounded by its operator norm

Source: https://mathoverflow.net/questions/385777
Credit: @vince-gonzalez

With `n, d → ∞` and `n/d → γ`, for a random `n × d` design matrix `X` whose rows are uniform on
the unit sphere and an independent random response `y`, the post asks for a high-probability
lower bound on the norm of the least squares solution.

Formalized here is the deterministic inequality every such bound is measured against: a
continuous linear functional satisfies `‖f x‖ ≤ ‖f‖ * ‖x‖`. Any high-probability estimate on the
size of a solution is a statement that the operator norm behaves better than this worst case for
typical `X`.

NOT captured: nothing here is random — there is no probability space, no sphere, no
independence, no `n/d → γ` and no high-probability statement. There is no least squares problem,
no normal equations and no pseudoinverse, and the bound here is an upper bound on a functional,
not a lower bound on a solution. The post's question is untouched.
-/

namespace OMA.S_mo_385777

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f : E →L[ℝ] ℝ) (x : E), ‖f x‖ ≤ ‖f‖ * ‖x‖ := by
  sorry

end OMA.S_mo_385777
