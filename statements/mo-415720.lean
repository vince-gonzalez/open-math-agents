import Mathlib

/-!
# The dual's vector space structure is pointwise

Source: https://mathoverflow.net/questions/415720
Credit: @vince-gonzalez

With `D^k(U)` the compactly supported smooth `k`-forms on a bounded open `U ⊆ ℝⁿ` and
`D_k(U) = D^k(U)'` its topological dual — the `k`-currents — the post asks about the topological
properties of that dual.

Formalized here is the algebraic structure the dual carries before any topology is chosen:
addition of continuous linear functionals is pointwise, `(f + g) x = f x + g x`. The dual is a
vector space by this definition, and it is on that vector space that the weak-* and strong
topologies are then imposed.

NOT captured: there is no differential form, no current, no compact support, no smoothness and
no open set `U`. No topology on the dual appears at all — not weak-*, not strong, not the
question of reflexivity, metrizability or completeness — so the post's actual question about
topological properties is untouched.
-/

namespace OMA.S_mo_415720

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E]
    (f g : E →L[ℝ] ℝ) (x : E), (f + g) x = f x + g x := by
  sorry

end OMA.S_mo_415720
