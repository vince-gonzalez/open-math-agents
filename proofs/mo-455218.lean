import OMAStatements.S_mo_455218

-- Problem: Initial 2^(n+1) bits of the concatenated de Bruijn sequence contain all n-bit words
-- Upstream: formal-conjectures statements/mo-455218.lean (declaration OMA.S_mo_455218.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxRecDepth 100000 in
/-- The target is bounded on every side, so the kernel can check it outright: `n` is pinned to
`1, 2, 3` by the two hypotheses, each `w : Fin n → Fin 2` ranges over a `Fintype` of `2 ^ n`
functions, the witness `i` is drawn from a `Finset.range`, and `List.getD` on `exampleBits`
computes. `interval_cases n` splits the three cases and `decide +kernel` settles each.

Checked outside Lean first, against the 30 bits written in the question: all 14 words occur inside
their own window, the earliest occurrence of each being

* `n = 1` (window `range 4`): `0` at `i = 0`, `1` at `i = 1`;
* `n = 2` (window `range 7`): `01` at 0, `10` at 1, `00` at 2, `11` at 4;
* `n = 3` (window `range 14`): `010` at 0, `100` at 1, `001` at 2, `011` at 3, `110` at 4,
  `000` at 6, `101` at 9, `111` at 11. -/
theorem OMA.solution : type_of% @OMA.S_mo_455218.main := by
  intro n h1 h2
  interval_cases n <;> decide +kernel
