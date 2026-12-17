import OMAStatements.S_mo_315215

-- Problem: Conjugation by an invertible pair preserves commuting
-- Upstream: formal-conjectures statements/mo-315215.lean (declaration OMA.S_mo_315215.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Only `W * V = 1` does any work, and it does it twice.

Multiplying two conjugates collapses the inner pair: `(V*X*W) * (V*Y*W) = V*X*(W*V)*Y*W = V*(X*Y)*W`.
So the left side of the equivalence says `V*(A*B)*W = V*(B*A)*W`, and sandwiching back by `W` on the
left and `V` on the right recovers `A*B = B*A`, since `W*(V*X*W)*V = (W*V)*X*(W*V) = X`.

Note the hypothesis `V*W = 1` is never needed: one-sided invertibility on the correct side is enough
for both directions, which is why neither branch below mentions it. Matrices here are square of a
fixed size, so this is `noncomm_ring` plus two rewrites - no determinants, no inverses. -/
theorem OMA.solution : type_of% @OMA.S_mo_315215.main := by
  intro n A B V W _ hWV
  have key : ∀ X Y : Matrix (Fin n) (Fin n) ℂ, (V * X * W) * (V * Y * W) = V * (X * Y) * W := by
    intro X Y
    calc (V * X * W) * (V * Y * W) = V * X * (W * V) * Y * W := by noncomm_ring
      _ = V * X * 1 * Y * W := by rw [hWV]
      _ = V * (X * Y) * W := by noncomm_ring
  have back : ∀ X : Matrix (Fin n) (Fin n) ℂ, W * (V * X * W) * V = X := by
    intro X
    calc W * (V * X * W) * V = (W * V) * X * (W * V) := by noncomm_ring
      _ = X := by rw [hWV]; noncomm_ring
  constructor
  · intro h
    rw [key, key] at h
    have h2 := congrArg (fun M => W * M * V) h
    simpa only [back] using h2
  · intro h
    rw [key, key, h]
