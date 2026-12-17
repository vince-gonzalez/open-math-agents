import OMAStatements.S_mo_130105

-- Problem: Two colors for the cubic lattice face-neighbor graph
-- Upstream: formal-conjectures statements/mo-130105.lean (declaration OMA.S_mo_130105.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The two points agree away from the coordinate `j`, so the difference of the coordinate sums
collapses to a single term:

`∑ i, x i - ∑ i, y i = ∑ i, (x i - y i) = x j - y j`,

because every `i ≠ j` contributes `x i - y i = 0` (`Finset.sum_eq_single`, with the
`j ∉ univ` branch impossible). At `j` the hypothesis gives `x j = y j + 1` or `y j = x j + 1`,
so the two sums differ by exactly `1` over `ℤ` and cannot be congruent mod `2`; `omega`
finishes from the linear facts. -/
theorem OMA.solution : type_of% @OMA.S_mo_130105.main := by
  rintro n x y ⟨j, hj, h⟩
  have hsum : (∑ i : Fin n, x i) - (∑ i : Fin n, y i) = x j - y j := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_eq_single j ?_ ?_
    · intro b _ hbj
      rw [h b hbj]
      ring
    · intro hj'
      exact absurd (Finset.mem_univ j) hj'
  rcases hj with hx | hy <;> omega
