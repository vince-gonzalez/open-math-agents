import OMAStatements.S_mo_396107

-- Problem: A Gaussian coefficient identity from Delsarte's work on t-designs
-- Upstream: formal-conjectures statements/mo-396107.lean (declaration OMA.S_mo_396107.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Every quantifier is bounded - `q ∈ {2, 3, 4}`, `v ∈ Finset.range 7`, then `m ≤ v`, `s ≤ m`,
`r ≤ m` and the guard `r + m ≤ v` - and `Ident` is an equation between two integers built from
`qb`, `Mob` and `pi'`, all of which compute: `qbN` is the `q`-Pascal recursion on naturals and `qb`
is a guarded cast of it. So the kernel can evaluate the statement outright. The statement file
establishes that `qbN` reduces in the kernel with its own
`example : (qbN 2 3 1, qbN 2 4 2) = (7, 35) := by decide +kernel`.

Checked outside Lean first, with Lean's own conventions reproduced - TRUNCATED natural subtraction
in `Mob`, `pi'` and the right-hand side, natural division in the `q ^ ((r - j) * (r - j - 1) / 2)`
exponent, and `qb` returning `0` off its range:

* 480 tuples satisfy the guard, and the identity holds for every one of them, no mismatch;
* the file's own anchors come out at `qbN 2 3 1 = 7` and `qbN 2 4 2 = 35`;
* the largest magnitude appearing on either side is 492,745, so nothing here needs big integers.

The truncated subtraction is the part worth stating, because `m - r` and `v - m - r` are naturals
cast into `ℤ` only after the subtraction in some places and before it in others, and a verification
that quietly used signed subtraction would agree with the Lean statement only by luck. -/
theorem OMA.solution : type_of% @OMA.S_mo_396107.main := by
  decide +kernel
