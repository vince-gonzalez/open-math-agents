import OMAStatements.S_mo_188699

-- Problem: No commutative group surjects onto the symmetric group on three letters
-- Upstream: formal-conjectures statements/mo-188699.lean (declaration OMA.S_mo_188699.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- A surjective homomorphic image of a commutative group is commutative, and `Equiv.Perm (Fin 3)` is
not. Given surjectivity, any two permutations are `f a` and `f b`, and
`f a * f b = f (a * b) = f (b * a) = f b * f a`. Applying that to the transpositions `(0 1)` and
`(1 2)`, whose products in the two orders are the two different 3-cycles, is a contradiction the
kernel checks by evaluation. -/
theorem OMA.solution : type_of% @OMA.S_mo_188699.main := by
  intro G _ f hf
  have hcomm : ∀ x y : Equiv.Perm (Fin 3), x * y = y * x := by
    intro x y
    obtain ⟨a, rfl⟩ := hf x
    obtain ⟨b, rfl⟩ := hf y
    rw [← map_mul, ← map_mul, mul_comm]
  have hbad := hcomm (Equiv.swap 0 1) (Equiv.swap 1 2)
  revert hbad
  decide
