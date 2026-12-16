import OMAStatements.S_mo_104889

-- Problem: Two polynomial families represented by 4x^2 + 2xy + 7y^2 - z^3
-- Upstream: formal-conjectures statements/mo-104889.lean (declaration OMA.S_mo_104889.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Both conjuncts are polynomial identities in `n` over `ℤ` once `Q` is unfolded, so `ring`
closes each. Checked beforehand in exact integer arithmetic for every `n` from `-200` to `200`:
the first family gives `6n + 1` and the second `6n - 3`, with no mismatch. -/
theorem OMA.solution : type_of% @OMA.S_mo_104889.main := by
  intro n
  constructor <;> (simp only [OMA.S_mo_104889.Q]; ring)
