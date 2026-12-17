import OMAStatements.S_mo_321862

-- Problem: Euler's prime-generating polynomial n^2 - n + 41 on 1..40
-- Upstream: formal-conjectures statements/mo-321862.lean (declaration OMA.S_mo_321862.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 4000000 in
/-- Two conjuncts that want different treatment.

The primality half is forty closed primality questions over `Finset.Icc 1 40`, all decidable, so the
kernel settles it: the values run from `f 1 = 41` to `f 40 = 1601`, and trial division on numbers that
small is cheap.

The injectivity half is NOT a finite check, because `Set.Icc 1 40` is a `Set` rather than a `Finset`
and carries no `Fintype` instance to enumerate. It does not need one. On `1 ≤ n` the polynomial is
strictly increasing, since `f b - f a = (b - a)(b + a - 1)`, so `StrictMonoOn.injOn` gives
injectivity for free. The one wrinkle is that `n ^ 2 - n` is TRUNCATED natural subtraction; it is
exact here because `n ≤ n ^ 2`, and `zify` is given those two facts so the goal moves to `ℤ`, where
`nlinarith` can use `a < b` and `1 ≤ a` without worrying about truncation.

Checked outside Lean first: `n ^ 2 - n + 41` is prime for every `n` in `1..40`, no exceptions, and the
forty values are pairwise distinct. -/
theorem OMA.solution : type_of% @OMA.S_mo_321862.main := by
  refine ⟨by decide +kernel, ?_⟩
  have hmono : StrictMonoOn (fun n : ℕ => n ^ 2 - n + 41) (Set.Icc 1 40) := by
    intro a ha b hb hab
    simp only [Set.mem_Icc] at ha hb
    have ha1 : a ≤ a ^ 2 := Nat.le_self_pow (by norm_num) a
    have hb1 : b ≤ b ^ 2 := Nat.le_self_pow (by norm_num) b
    have ha' : 1 ≤ a := ha.1
    simp only
    zify [ha1, hb1]
    nlinarith [ha', hab, sq_nonneg ((a : ℤ) - b)]
  exact hmono.injOn
