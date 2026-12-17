import OMAStatements.S_mo_194961

-- Problem: The number of vectors in (ZMod 2)^2 with first coordinate zero
-- Upstream: formal-conjectures statements/mo-194961.lean (declaration OMA.S_mo_194961.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- A four-element type cut down by one coordinate. `Fin 2 → ZMod 2` has four elements, and fixing
`x 0 = 0` leaves the two with `x 1` free, so the card is `2`. The predicate is decidable and the type
is a finite function type, so the kernel evaluates the card directly. -/
theorem OMA.solution : type_of% @OMA.S_mo_194961.main := by
  decide
