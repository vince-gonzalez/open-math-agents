import OMAStatements.S_mo_348907

-- Problem: A recursion for lattice paths in C(d, n) counted by ascents
-- Upstream: formal-conjectures statements/mo-348907.lean (declaration OMA.S_mo_348907.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Everything in both conjuncts is a closed computation. `N d n k` is the length of a filtered list
of words, `words d (d * n)` is built by `Nat.rec` over `List.finRange`, and `isPath` and `asc` return
`Bool`, so the kernel can evaluate the whole statement: the quantifiers are `∀ n ∈ Finset.Icc 2 5`
and `∀ k ∈ Finset.range _` for `d = 2`, and `∀ n ∈ Finset.Icc 2 2` for `d = 3`.

The enumerations stay small: `d = 2, n = 5` is `2 ^ 10 = 1024` words of length 10, and `d = 3, n = 2`
is `3 ^ 6 = 729` words of length 6, with the recursive calls `N d (n - 1) _` smaller again.

Checked outside Lean first by the same enumeration, all 17 instances, no mismatch:

| d | n | k | N d n k | both sides |
|---|---|---|---|---|
| 2 | 2 | 0, 1 | 1, 1 | 3, 3 |
| 2 | 3 | 0..2 | 1, 3, 1 | 6, 18, 6 |
| 2 | 4 | 0..3 | 1, 6, 6, 1 | 10, 60, 60, 10 |
| 2 | 5 | 0..4 | 1, 10, 20, 10, 1 | 15, 150, 300, 150, 15 |
| 3 | 2 | 0..2 | 1, 3, 1 | 4, 12, 4 |

The `d = 2` counts coming out as 1, 10, 20, 10, 1 are the Narayana numbers, which is the independent
check that `isPath` and `asc` were read the way the file means them. -/
theorem OMA.solution : type_of% @OMA.S_mo_348907.main := by
  decide +kernel
