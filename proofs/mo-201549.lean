import OMAStatements.S_mo_201549

-- Problem: When two Dedekind sums are equal
-- Upstream: formal-conjectures statements/mo-201549.lean (declaration OMA.S_mo_201549.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Everything here is finite: eight moduli, and for each one the pairs `(h1, h2)` drawn from
`Finset.Ico 1 k`, which is 881 pairs in all. Each side is decidable - the left by equality of two
rationals, the right by `Nat.ModEq`, which is `a % n = b % n` - so the kernel can settle the whole
statement by evaluation. The statement file itself evaluates a Dedekind sum that way
(`example : dedekind 1 5 = 1 / 5 := by decide +kernel`).

Checked outside Lean first, in exact rational arithmetic, so the claim was known true before it was
asked of the kernel: all 881 pairs agree with the congruence condition, with no mismatch, and the
two anchors come out at `s(1,5) = 1/5` (matching the file's own example) and `s(1,19) = 51/38`. -/
theorem OMA.solution : type_of% @OMA.S_mo_201549.main := by
  decide +kernel
