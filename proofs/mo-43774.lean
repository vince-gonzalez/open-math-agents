import OMAStatements.S_mo_43774

-- Problem: Representations of n by 2x^2 + y^2 + z^2, integer or half-integer triples
-- Upstream: formal-conjectures statements/mo-43774.lean (declaration OMA.S_mo_43774.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxRecDepth 4000000 in
/-- `rInt` and `rHalf` are cardinalities of explicit `Finset.filter`s over a product of three
`Finset.range`s, so `r` is computable and the whole list equality is decidable: the kernel can
count.

Checked in exact integer arithmetic before compiling, with the same boxes and the same `% 2 = 1`
oddness test the statement uses (Lean's `Int.emod` and Python's `%` agree in sign on negatives, so
the counts transfer):

  r(1..20) = 12, 6, 24, 12, 24, 8, 48, 6, 36, 24, 24, 24, 72, 0, 48, 12, 48, 30, 72, 24

which is the claimed list, `r(14) = 0` included.

The work is 55,672 triples over the twenty values of `n` (the largest single box is
`(2 * Nat.sqrt 80 + 1) ^ 3 = 4913` for the half-integer count at `n = 20`), so `maxRecDepth` is
raised well past the default. -/
theorem OMA.solution : type_of% @OMA.S_mo_43774.main := by
  decide +kernel
