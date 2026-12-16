import OMAStatements.S_mo_333764

-- Problem: Question about parametric representations of solutions to $x^3+y^3+z^3=n \in \mathbb N$
-- Upstream: formal-conjectures statements/mo-333764.lean:0 (declaration OMA.S_mo_333764.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

open Polynomial

/-- Classical parametric identities for `n = 1` and `n = 2`.

For `n = 1`:  `(9X⁴)³ + (3X - 9X⁴)³ + (1 - 9X³)³ = 1`.
For `n = 2`:  `(1 + 6X³)³ + (1 - 6X³)³ + (-6X²)³ = 2`,
since `(1 + u)³ + (1 - u)³ = 2 + 6u²` and `6 * (6X³)² = 216X⁶ = (6X²)³`.
In both cases the first polynomial has positive degree, so the family is genuinely
parametric rather than the constant solution. -/
theorem OMA.solution : type_of% @OMA.S_mo_333764.main := by
  rintro n (rfl | rfl)
  · refine ⟨9 * X ^ 4, 3 * X - 9 * X ^ 4, 1 - 9 * X ^ 3, ?_, by push_cast; ring⟩
    have h : (9 * X ^ 4 : ℤ[X]).natDegree = 4 := by compute_degree!
    omega
  · refine ⟨1 + 6 * X ^ 3, 1 - 6 * X ^ 3, -(6 * X ^ 2), ?_, by push_cast; ring⟩
    have h : (1 + 6 * X ^ 3 : ℤ[X]).natDegree = 3 := by compute_degree!
    omega
