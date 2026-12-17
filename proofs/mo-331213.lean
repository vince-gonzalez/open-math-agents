import OMAStatements.S_mo_331213

-- Problem: A one-term inequality from a pricing model
-- Upstream: formal-conjectures statements/mo-331213.lean (declaration OMA.S_mo_331213.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The difference is a single product. Subtracting the two sides,

    u₁ * (φ₁ * p₁ + φ * p₂ * u₁) - p₁ * u₁ * φ₁ = φ * p₂ * u₁ ^ 2

and all three factors are nonnegative: `φ` and `p₂` by hypothesis, `u₁ ^ 2` always. Note that no sign
is needed on `u₁` itself - it appears squared - and none on `p₁` or `φ₁`, which cancel exactly. Those
cancellations are why `nlinarith` only needs the square and the one product as hints. -/
theorem OMA.solution : type_of% @OMA.S_mo_331213.main := by
  intro p₁ p₂ u₁ φ φ₁ hφ hp₂
  nlinarith [sq_nonneg u₁, mul_nonneg hφ hp₂, mul_nonneg (mul_nonneg hφ hp₂) (sq_nonneg u₁)]
