import OMAStatements.S_mo_172405

-- Problem: Every subset of a group lies inside (A * A inverse) * A
-- Upstream: formal-conjectures statements/mo-172405.lean (declaration OMA.S_mo_172405.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- One element does all the work. For `a ∈ A`, write `a = (a * a⁻¹) * a`: the bracket is `1`, which
lies in `A * A⁻¹` because `a ∈ A` and `a⁻¹ ∈ A⁻¹`, and multiplying it by `a ∈ A` lands in
`(A * A⁻¹) * A`.

Nothing is assumed about `A` - it need not be a subgroup, and it may be empty, in which case the
inclusion is vacuous. The identity never has to be in `A` either; it is manufactured as `a * a⁻¹`
from the very element being placed. -/
theorem OMA.solution : type_of% @OMA.S_mo_172405.main := by
  intro G _ A a ha
  refine ⟨1, ?_, a, ha, one_mul a⟩
  exact ⟨a, ha, a⁻¹, by simpa using ha, mul_inv_cancel a⟩
