import OMAStatements.S_mo_269368

-- Problem: Fixed points of x = g^x modulo p for primitive roots g
-- Upstream: formal-conjectures statements/mo-269368.lean (declaration OMA.S_mo_269368.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Everything here is closed and finite, and the statement file says so itself: it declares
`instance (p g : ℕ) : Decidable (IsGen p g)`, because `IsGen` quantifies over `Finset.Ico 1 p` and
`Finset.range (p - 1)` rather than over all naturals. `fixCount` is a `Finset.card`, and the outer
quantifier ranges over an explicit list of twenty triples. So the kernel can simply evaluate it.

The arithmetic stays small. Every modulus is at most 17, so `IsGen p g` costs at most 16 x 16
residue computations and `fixCount p g` at most 15, and the largest power that ever appears is
`14 ^ 15 = 155568095557812224`, comfortably inside the kernel's native integers. Note that `g ^ k % p`
raises first and reduces afterwards, rather than multiplying modulo `p` as one would by hand - that
is what keeps the numbers as large as they are, and it is still nothing.

Checked outside Lean first by the same definitions: all twenty triples, `IsGen` true for each and
`fixCount` matching the stated value in every case, no mismatch. -/
theorem OMA.solution : type_of% @OMA.S_mo_269368.main := by
  decide +kernel
