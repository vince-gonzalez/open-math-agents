import OMAStatements.S_mo_210144

-- Problem: Primes one more than a divisor of lcm(1,...,4)
-- Upstream: formal-conjectures statements/mo-210144.lean (declaration OMA.S_mo_210144.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 4000000 in
set_option maxRecDepth 400000 in
/-- `(Finset.Icc 1 4).lcm id = 12`, whose divisors are 1, 2, 3, 4, 6, 12, giving `1 + d` in
2, 3, 4, 5, 7, 13, of which the primes are exactly 2, 3, 5, 7, 13. Checked outside Lean first.

The only real step is the forward one. The set is written with an unbounded `∃ d : ℕ`, so it is not
decidable as it stands, but `d ∣ 12` forces `d ≤ 12` by `Nat.le_of_dvd`, and once `d` is bounded
`interval_cases` turns it into thirteen closed questions. Reverting both hypotheses before `decide`
matters: each case then asks `d ∣ 12 → (1 + d).Prime → ...`, which is decidable outright, instead of
leaving facts about `d` stranded in the context. That disposes of `d = 0` (1 is not prime) and of
`d = 5, 7, 8, 9, 10, 11` (not divisors) in the same stroke.

The reverse direction just names the divisor for each of the five primes: 1, 2, 4, 6, 12. -/
theorem OMA.solution : type_of% @OMA.S_mo_210144.main := by
  have hlcm : (Finset.Icc 1 4).lcm id = 12 := by decide
  ext q
  simp only [Set.mem_setOf_eq, hlcm, Finset.coe_insert, Set.mem_insert_iff,
    Finset.coe_singleton, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hp, d, hd, rfl⟩
    have hd12 : d ≤ 12 := Nat.le_of_dvd (by norm_num) hd
    interval_cases d <;>
      first
        | (revert hp hd; decide)
        | (revert hd hp; decide)
        | decide
        | simp_all
  · rintro (rfl | rfl | rfl | rfl | rfl)
    · exact ⟨by norm_num, 1, by norm_num, by norm_num⟩
    · exact ⟨by norm_num, 2, by norm_num, by norm_num⟩
    · exact ⟨by norm_num, 4, by norm_num, by norm_num⟩
    · exact ⟨by norm_num, 6, by norm_num, by norm_num⟩
    · exact ⟨by norm_num, 12, by norm_num, by norm_num⟩
