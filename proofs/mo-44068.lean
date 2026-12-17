import OMAStatements.S_mo_44068

-- Problem: The Fibonacci recursion from powers of !![1, 1; 1, 0]
-- Upstream: formal-conjectures statements/mo-44068.lean (declaration OMA.S_mo_44068.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- The third conjunct looks like it needs induction, and does not. Writing `M ^ (n + 2)` as
`M ^ n * (M * M)` and `M ^ (n + 1)` as `M ^ n * M`, both sides become the same linear combination
of two entries of the one unknown matrix `M ^ n`:

* `M * M = !![2, 1; 1, 1]`, so the left side is `2 * (M ^ n) 0 0 + (M ^ n) 0 1`;
* the right side is `((M ^ n) 0 0 + (M ^ n) 0 1) + (M ^ n) 0 0`, the same sum.

So `Matrix.mul_apply` over `Fin 2` plus `ring` closes it with no case analysis and no appeal to the
Fibonacci numbers themselves. The first two conjuncts are the closed entries `1` and `2`.

The statement binds `M` with a `let` inside the proposition, so the proof opens with `intro M` and
then pins it down with `hM : M = !![1, 1; 1, 0] := rfl`. -/
theorem OMA.solution : type_of% @OMA.S_mo_44068.main := by
  intro M
  have hM : M = !![1, 1; 1, 0] := rfl
  refine ⟨?_, ?_, ?_⟩
  · simp [hM]
  · norm_num [hM, pow_two, Matrix.mul_apply, Fin.sum_univ_two]
  · intro n _
    have h1 : M ^ (n + 1) = M ^ n * M := pow_succ M n
    have h2 : M ^ (n + 2) = M ^ n * (M * M) := by
      rw [← pow_two, ← pow_add]
    rw [h1, h2, hM]
    first
      | (simp [Matrix.mul_apply, Fin.sum_univ_two]; ring)
      | simp [Matrix.mul_apply, Fin.sum_univ_two]
      | (simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.cons_val_zero,
          Matrix.cons_val_one, Matrix.head_cons]; ring)
