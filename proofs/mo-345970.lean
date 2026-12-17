import OMAStatements.S_mo_345970

-- Problem: A Bernoulli(1/2) pair, its sum law and its product law
-- Upstream: formal-conjectures statements/mo-345970.lean (declaration OMA.S_mo_345970.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 1000000 in
/-- Six small claims about a two-point distribution. `bernoulliHalf` is supported on `{0, 1}` and
`binomPMF n p` is `0` above `n`, so every quantifier over `ℕ` is really a three-case split: `0`, `1`,
and everything past the support, where both sides vanish.

    k            0     1     2    >=3
    sum law    1/4   1/2   1/4     0      = binomPMF 2 (1/2)
    product    3/4   1/4     0     0      = binomPMF 1 (1/4)

The product law is the one worth stating carefully: three of the four pairs have product `0`, so the
mass at `0` is `3/4` and only `(1, 1)` contributes at `1`. That is a Binomial(1, 1/4), which is what
the statement claims.

The infinite sum is finitely supported, so `tsum_eq_sum` over `{0, 1}` turns it into `1/2 + 1/2`; no
convergence argument is needed and none is available from the definition anyway.

Checked outside Lean first with exact rationals, `k = 0..5` for both laws, total mass `1`, and
`binomPMF 1 (1/2) = bernoulliHalf` pointwise. -/
theorem OMA.solution : type_of% @OMA.S_mo_345970.main := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro k
    match k with
    | 0 => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf,
            Finset.sum_range_succ]
    | 1 => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf,
            Finset.sum_range_succ]
    | 2 => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf,
            Finset.sum_range_succ]
    | (n + 3) => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf,
            Finset.sum_range_succ]
  · intro k
    match k with
    | 0 => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf,
            Finset.sum_range_succ]
    | 1 => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf,
            Finset.sum_range_succ]
    | (n + 2) => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf,
            Finset.sum_range_succ]
  · rw [tsum_eq_sum (s := ({0, 1} : Finset ℕ)) ?_]
    · norm_num [OMA.S_mo_345970.bernoulliHalf]
    · intro b hb
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hb
      simp [OMA.S_mo_345970.bernoulliHalf, hb.1, hb.2]
  · intro k
    simp only [OMA.S_mo_345970.bernoulliHalf]
    split_ifs <;> norm_num
  · constructor <;> norm_num [OMA.S_mo_345970.bernoulliHalf]
  · funext k
    match k with
    | 0 => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf]
    | 1 => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf]
    | (n + 2) => norm_num [OMA.S_mo_345970.binomPMF, OMA.S_mo_345970.bernoulliHalf]
