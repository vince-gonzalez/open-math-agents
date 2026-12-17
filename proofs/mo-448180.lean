import OMAStatements.S_mo_448180

-- Problem: The descent set maximizing the number of permutations
-- Upstream: formal-conjectures statements/mo-448180.lean (declaration OMA.S_mo_448180.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Closed and small enough to evaluate. `n` runs over `Finset.Icc 1 6`, `S` over the powerset of
`Finset.Icc 1 (n - 1)` - at most 2^5 = 32 sets - and `beta n S` is the length of a filtered list of
`(List.range n).permutations'`, so at most 720 permutations of six elements. Everything is a `Finset`
or `List` computation on naturals, and the comparison is `≤` on `ℕ`, so the kernel can settle it
outright.

Checked outside Lean first, mirroring `descSet` and `beta` exactly: 63 subset-checks over
`n = 1..6`, no violation.

The useful part of that check is not the absence of violations but what the maxima turned out to be:

    n        1   2   3   4   5    6
    beta odd  1   1   2   5  16   61
    beta even 1   1   2   5  16   61
    max beta  1   1   2   5  16   61

1, 1, 2, 5, 16, 61 are the Euler zigzag numbers, which is exactly what the permutations with an
alternating descent set are counted by. Reproducing them from an independent reading of `descSet`
is the evidence that the definition was read the way the file means it - the bound is attained at
the alternating sets, and attained by both of them. -/
theorem OMA.solution : type_of% @OMA.S_mo_448180.main := by
  decide +kernel
