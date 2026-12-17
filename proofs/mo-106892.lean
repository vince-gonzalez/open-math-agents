import OMAStatements.S_mo_106892

-- Problem: When one interval lies strictly below another
-- Upstream: formal-conjectures statements/mo-106892.lean (declaration OMA.S_mo_106892.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- For `a ≤ b` and `c ≤ d`, the single comparison `b < c` already forces all four. Forward: `b < c`
gives `a < c` through `a ≤ b`, then `a < d` and `b < d` through `c ≤ d`. Backward is immediate, since
`b < c` is itself the third conjunct - the content of the statement is that the other three carry no
extra information once the endpoints are ordered. -/
theorem OMA.solution : type_of% @OMA.S_mo_106892.main := by
  intro a b c d hab hcd
  constructor
  · intro h
    exact ⟨by linarith, by linarith, h, by linarith⟩
  · intro h
    exact h.2.2.1
