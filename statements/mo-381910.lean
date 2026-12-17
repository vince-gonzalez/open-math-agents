import Mathlib

/-!
# The sup norm on bounded continuous functions obeys the triangle inequality

Source: https://mathoverflow.net/questions/381910
Credit: @vince-gonzalez

For a smooth compact manifold `M` and `k ≥ 1`, the post endows the `C^k` vector fields
`𝔛^k(M, TM)` with their natural norm — compactness making it finite — and asks how regularly the
flow of a vector field depends on the field itself.

Formalized here is the norm that makes `𝔛^k(M, TM)` a normed space in the first place: on bounded
continuous functions into a normed group, the sup norm satisfies `‖f + g‖ ≤ ‖f‖ + ‖g‖`. Without
this there is no metric on the space of vector fields and no sense in which the flow depends on
the field continuously.

NOT captured: there is no manifold, no tangent bundle, no vector field and no flow. Nothing here
is `C^k` for `k ≥ 1` — these are merely continuous bounded functions — and compactness of `M` does
not appear. The regularity of the dependence, which is the post's actual question, is not
addressed.
-/

namespace OMA.S_mo_381910

theorem main : ∀ (α E : Type) [TopologicalSpace α] [NormedAddCommGroup E]
    (f g : BoundedContinuousFunction α E), ‖f + g‖ ≤ ‖f‖ + ‖g‖ := by
  sorry

end OMA.S_mo_381910
