import OMAStatements.S_mo_424040

-- Problem: Parity-alternating 321-avoiding permutations
-- Upstream: formal-conjectures statements/mo-424040.lean (declaration OMA.S_mo_424040.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Closed and finite. `n` runs over `Finset.Icc 1 7`, and `count n` filters `perms (List.range' 1 n)`
by two `Bool` predicates, so the largest case is the 5040 permutations of seven elements, each tested
by `Avoids321` over triples of positions. Everything is `List` and `ℕ` computation and the claim is an
equation between naturals, so the kernel can evaluate it directly.

Checked outside Lean first, mirroring `ParityAlt` (position `k` holds a value of parity `(k+1) % 2`,
so odd, even, odd, ...) and `Avoids321` (no `i < j < k` with `l i > l j > l k`):

    n      1  2  3  4  5  6   7
    count  1  1  1  2  3  6  11

which is the list the statement asserts, term for term. -/
theorem OMA.solution : type_of% @OMA.S_mo_424040.main := by
  decide +kernel
