import OMAStatements.S_mo_85443

-- Problem: All pair-complement sums vanish exactly when the vector is constant
-- Upstream: formal-conjectures statements/mo-85443.lean (declaration OMA.S_mo_85443.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Sixteen vectors and twelve ordered pairs, all over `ZMod 2`: finite in every direction, so the
kernel can check the equivalence outright.

Checked outside Lean first over all 16 vectors in `(ZMod 2)^4`: the two sides agree every time. Worth
noting which vectors satisfy them - only the all-zero and all-one vectors, since in characteristic two
"constant" means `c f = c 0` for all `f`, and the complement of a pair in `Fin 4` is itself a pair, so
the condition says every pair sums to zero. -/
theorem OMA.solution : type_of% @OMA.S_mo_85443.main := by
  decide
