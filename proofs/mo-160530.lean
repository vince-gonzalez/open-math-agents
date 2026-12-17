import OMAStatements.S_mo_160530

-- Problem: Nonextendable partial Hadamard matrices: the case n = 4
-- Upstream: formal-conjectures statements/mo-160530.lean (declaration OMA.S_mo_160530.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxRecDepth 100000 in
/-- `IsLeast` splits into membership and a lower bound, and both halves are finite here.

For membership, the witness is the standard `4 × 4` Hadamard matrix (`+` written `true`):

    + + + +        its four rows are pairwise orthogonal, and they span, so the only real vector
    + + - -        orthogonal to all four is zero - which no `±1` vector is. The kernel confirms
    + - + -        that directly by running over all 16 candidate rows `r`.
    + - - +

For the lower bound, suppose some `m` is in the set with `m < 4`. Then `m` is `0`, `1`, `2` or `3`,
and each case is a finite search over `(Fin m → Fin 4 → Bool)`, at worst `16 ^ 3 = 4096` matrices.

Checked outside Lean first, by the same exhaustive search: the witness above is orthogonal and
non-extendable, and the number of qualifying matrices is 0 at each of `m = 0, 1, 2, 3`. The reason
is uniform - with fewer than four rows the orthogonal complement is still at least one-dimensional,
and in dimension 4 it always contains a `±1` vector - but the proof does not need the reason. -/
theorem OMA.solution : type_of% @OMA.S_mo_160530.main := by
  constructor
  · refine ⟨![![true, true, true, true], ![true, true, false, false],
      ![true, false, true, false], ![true, false, false, true]], ?_, ?_⟩
    · simp only [OMA.S_mo_160530.Ortho]
      decide +kernel
    · decide +kernel
  · intro m hm
    by_contra hlt
    push_neg at hlt
    interval_cases m <;> revert hm <;>
      simp only [Set.mem_setOf_eq, OMA.S_mo_160530.Ortho] <;> decide +kernel
