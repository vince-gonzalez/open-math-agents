import OMAStatements.S_mo_315969

-- Problem: Large solutions of a/(b+c) + b/(a+c) + c/(a+b) = n
-- Upstream: formal-conjectures statements/mo-315969.lean (declaration OMA.S_mo_315969.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Both conjuncts are closed rational arithmetic: `f a b c` is `a/(b+c) + b/(a+c) + c/(a+b)` over
`ℚ`, and the arguments are literals. Nothing here is a limit, an approximation or an inequality -
the two values are exactly 4 and exactly 424 - so this is a computation rather than a proof, and the
only question is whether the numbers frighten the normaliser. They should not: the first triple runs
to 81 digits, which is nothing to the arbitrary-precision integers underneath `ℚ`.

Checked outside Lean first with exact rational arithmetic, no floating point anywhere:
`f a₁ b₁ c₁ = 4` and `f a₂ b₂ c₂ = 424`, both exact equalities rather than near misses.

Several routes are tried because the shape `(a : ℚ) / (↑b + ↑c)` can need the casts moved before the
numerals can be combined, and if the normaliser balks the kernel can simply evaluate it instead. -/
theorem OMA.solution : type_of% @OMA.S_mo_315969.main := by
  refine ⟨?_, ?_⟩ <;>
    first
      | norm_num [OMA.S_mo_315969.f]
      | (simp only [OMA.S_mo_315969.f]; push_cast; norm_num)
      | (unfold OMA.S_mo_315969.f; push_cast; ring_nf; norm_num)
      | decide +kernel
