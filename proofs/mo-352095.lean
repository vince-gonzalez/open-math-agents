import OMAStatements.S_mo_352095

-- Problem: Counting labelled rectangles in an n x n grid by side direction
-- Upstream: formal-conjectures statements/mo-352095.lean (declaration OMA.S_mo_352095.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Closed and finite. `labelled n side` is the card of a filter over
`(range n ×ˢ range n)` to the fourth power, so the three cases are 256, 6561 and 65536 tuples, and
`isRect` is a handful of equalities and disequalities on naturals and integers. The kernel can count
them.

Checked outside Lean first, mirroring `isRect`, `axisSide` and `diagSide` exactly:

    n   tuples   axis   claim 8*C(n,2)^2   diag   12*diag   claim 8*n*(n-1)^2*(n-2)
    2      256      8                  8      0         0                         0
    3     6561     72                 72      8        96                        96
    4    65536    288                288     48       576                       576

The `n = 2` row is the one that makes the second conjunct worth checking rather than assuming: a
2 x 2 grid has no rectangle with a diagonal side at all, so both sides are `0`, and the identity is
carried by `n - 2 = 0` in truncated subtraction rather than by any geometry. -/
theorem OMA.solution : type_of% @OMA.S_mo_352095.main := by
  decide +kernel
