import OMAStatements.S_mo_291946

-- Problem: Closed form of the sum of binomial coefficients C(2z, z - k n)
-- Upstream: formal-conjectures statements/mo-291946.lean (declaration OMA.S_mo_291946.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 1000000 in
/-- The root-of-unity filter, for every modulus `n ≥ 1`.

The proof is in two halves, neither of which needs anything about `ζ` beyond primitivity.

* The filter. For `m : ℤ`, `∑_{t < n} ζ^{tm}` is `n` when `n ∣ m` and `0` otherwise: the terms are
  the powers of `ζ^m`, which is `1` exactly when `n ∣ m`
  (`IsPrimitiveRoot.zpow_eq_one_iff_dvd`), and otherwise `(ζ^m - 1)` times the geometric sum is
  `(ζ^m)^n - 1 = 0` with the first factor nonzero, so the sum vanishes.
* The algebra. Expanding `(1 + ζ^t)^{2z}` by the binomial theorem and exchanging the two sums turns
  the weighted sum into `∑_j C(2z, j) ∑_t ζ^{t(j - z)}`, and the filter collapses it to `n` times
  the sum of `C(2z, j)` over the `j` congruent to `z` modulo `n`.
* The combinatorics, entirely in `ℕ`. Among `0 ≤ j ≤ 2z` the indices congruent to `z` are `z` itself
  together with `z - kn` and `z + kn` for `1 ≤ k ≤ ⌊z/n⌋`; the two families are matched to
  `Finset.Icc 1 (z / n)` by `Finset.sum_nbij'`, and `Nat.choose_symm` identifies the upper family
  with the lower one, since `2z - (z + kn) = z - kn`. Hence the congruence-class sum is
  `2 * ∑_k C(2z, z - kn) + C(2z, z)`, which is the halving.

Dividing by `2n` and subtracting `C(2z, z)/2` gives the statement. Truncated subtraction on `ℕ` is
handled by abstracting `k * n` to an atom before `omega`. -/
theorem OMA.solution : type_of% @OMA.S_mo_291946.main := by
  intro n z ζ hn hζ
  classical
  have hfilt : ∀ m : ℤ, ∑ t ∈ Finset.range n, (ζ ^ (t : ℤ)) ^ m
      = if (n : ℤ) ∣ m then (n : ℂ) else 0 := by
    intro m
    have hζ0 : ζ ≠ 0 := hζ.ne_zero hn.ne'
    have hrw : ∀ t : ℕ, (ζ ^ (t : ℤ)) ^ m = (ζ ^ m) ^ t := by
      intro t
      rw [← zpow_natCast (ζ ^ m) t, ← zpow_mul, ← zpow_mul, mul_comm]
    simp only [hrw]
    by_cases hd : (n : ℤ) ∣ m
    · have h1 : ζ ^ m = 1 := (hζ.zpow_eq_one_iff_dvd m).2 hd
      rw [if_pos hd, h1]
      simp
    · have h1 : ζ ^ m ≠ 1 := fun h => hd ((hζ.zpow_eq_one_iff_dvd m).1 h)
      have hpow : (ζ ^ m) ^ n = 1 := by
        rw [← zpow_natCast (ζ ^ m) n, ← zpow_mul, mul_comm, zpow_mul]
        rw [zpow_natCast, hζ.pow_eq_one, one_zpow]
      have hgeom := geom_sum_mul (ζ ^ m) n
      rw [hpow, sub_self] at hgeom
      rw [if_neg hd]
      rcases mul_eq_zero.1 hgeom with h | h
      · exact h
      · exact absurd (by linear_combination h : ζ ^ m = 1) h1
  have hstep1 : ∑ t ∈ Finset.range n, (ζ ^ t)⁻¹ ^ z * (1 + ζ ^ t) ^ (2 * z)
      = (n : ℂ) * ∑ j ∈ Finset.filter (fun j : ℕ => (n : ℤ) ∣ ((j : ℤ) - (z : ℤ)))
          (Finset.range (2 * z + 1)), ((2 * z).choose j : ℂ) := by
    have hζ0 : ζ ≠ 0 := hζ.ne_zero hn.ne'
    have hpow0 : ∀ t : ℕ, (ζ : ℂ) ^ t ≠ 0 := fun t => pow_ne_zero _ hζ0
    have hexp : ∀ t ∈ range n, (ζ ^ t)⁻¹ ^ z * (1 + ζ ^ t) ^ (2 * z)
        = ∑ j ∈ range (2 * z + 1), ((2 * z).choose j : ℂ) * (ζ ^ (t : ℤ)) ^ ((j : ℤ) - (z : ℤ)) := by
      intro t _
      rw [add_comm (1 : ℂ) (ζ ^ t), add_pow, Finset.mul_sum]
      refine Finset.sum_congr rfl fun j hj => ?_
      have hz : (ζ ^ (t : ℤ)) ^ ((j : ℤ) - (z : ℤ)) = (ζ ^ t) ^ j * ((ζ ^ t) ^ z)⁻¹ := by
        have h1 : ((ζ ^ t) ^ j : ℂ) = ζ ^ ((t : ℤ) * (j : ℤ)) := by
          rw [zpow_mul, zpow_natCast, zpow_natCast]
        have h2 : ((ζ ^ t) ^ z : ℂ) = ζ ^ ((t : ℤ) * (z : ℤ)) := by
          rw [zpow_mul, zpow_natCast, zpow_natCast]
        rw [h1, h2, ← zpow_neg, ← zpow_add₀ hζ0, ← zpow_mul]
        congr 1
        ring
      rw [hz, inv_pow]
      ring
    rw [Finset.sum_congr rfl hexp, Finset.sum_comm]
    have hin : ∀ j ∈ range (2 * z + 1),
        ∑ t ∈ range n, ((2 * z).choose j : ℂ) * (ζ ^ (t : ℤ)) ^ ((j : ℤ) - (z : ℤ))
          = ((2 * z).choose j : ℂ) * (if (n : ℤ) ∣ ((j : ℤ) - (z : ℤ)) then (n : ℂ) else 0) := by
      intro j _
      rw [← Finset.mul_sum, hfilt]
    rw [Finset.sum_congr rfl hin, Finset.mul_sum, Finset.sum_filter]
    refine Finset.sum_congr rfl fun j _ => ?_
    by_cases h : (n : ℤ) ∣ ((j : ℤ) - (z : ℤ))
    · rw [if_pos h, if_pos h]; ring
    · rw [if_neg h, if_neg h]; ring
  have hstep2 : 2 * (∑ k ∈ Finset.Icc 1 (z / n), ((2 * z).choose (z - k * n)))
      + (2 * z).choose z
      = ∑ j ∈ Finset.filter (fun j : ℕ => (n : ℤ) ∣ ((j : ℤ) - (z : ℤ)))
          (Finset.range (2 * z + 1)), (2 * z).choose j := by
    classical
    have hkz : ∀ k ∈ Icc 1 (z / n), 1 ≤ k ∧ k * n ≤ z := by
      intro k hk
      rw [Finset.mem_Icc] at hk
      refine ⟨hk.1, ?_⟩
      calc k * n ≤ (z / n) * n := Nat.mul_le_mul_right _ hk.2
        _ ≤ z := Nat.div_mul_le_self z n
    set F := Finset.filter (fun j : ℕ => (n : ℤ) ∣ ((j : ℤ) - (z : ℤ))) (range (2 * z + 1)) with hF
    -- from `n ∣ j - z` in ℤ to a natural multiple, on each side of z
    have hbelow : ∀ j, j ∈ F → j < z → ∃ c, 0 < c ∧ z - j = n * c := by
      intro j hj hjz
      simp only [hF, Finset.mem_filter, Finset.mem_range] at hj
      have h1 : ((z - j : ℕ) : ℤ) = -((j : ℤ) - (z : ℤ)) := by
        push_cast [Nat.cast_sub hjz.le]; ring
      have h2 : (n : ℤ) ∣ ((z - j : ℕ) : ℤ) := by rw [h1]; exact dvd_neg.2 hj.2
      obtain ⟨c, hc⟩ : n ∣ (z - j) := by exact_mod_cast h2
      refine ⟨c, ?_, hc⟩
      rcases Nat.eq_zero_or_pos c with rfl | h
      · rw [Nat.mul_zero] at hc; omega
      · exact h
    have habove : ∀ j, j ∈ F → z < j → ∃ c, 0 < c ∧ j - z = n * c := by
      intro j hj hjz
      simp only [hF, Finset.mem_filter, Finset.mem_range] at hj
      have h1 : ((j - z : ℕ) : ℤ) = (j : ℤ) - (z : ℤ) := by
        push_cast [Nat.cast_sub hjz.le]; ring
      have h2 : (n : ℤ) ∣ ((j - z : ℕ) : ℤ) := by rw [h1]; exact hj.2
      obtain ⟨c, hc⟩ : n ∣ (j - z) := by exact_mod_cast h2
      refine ⟨c, ?_, hc⟩
      rcases Nat.eq_zero_or_pos c with rfl | h
      · rw [Nat.mul_zero] at hc; omega
      · exact h
    -- split F at z
    have e1 : (F.filter (fun j => ¬ j < z)).filter (fun j => j = z) = F.filter (fun j => j = z) := by
      ext j
      simp only [Finset.mem_filter]
      constructor
      · rintro ⟨⟨h1, _⟩, rfl⟩; exact ⟨h1, rfl⟩
      · rintro ⟨h1, rfl⟩; exact ⟨⟨h1, by omega⟩, rfl⟩
    have e2 : (F.filter (fun j => ¬ j < z)).filter (fun j => ¬ j = z) = F.filter (fun j => z < j) := by
      ext j
      simp only [Finset.mem_filter]
      constructor
      · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, by omega⟩
      · rintro ⟨h1, h2⟩; exact ⟨⟨h1, by omega⟩, by omega⟩
    have hsplit : ∑ j ∈ F, (2 * z).choose j
        = (∑ j ∈ F.filter (fun j => j < z), (2 * z).choose j)
          + (∑ j ∈ F.filter (fun j => j = z), (2 * z).choose j)
          + (∑ j ∈ F.filter (fun j => z < j), (2 * z).choose j) := by
      rw [← Finset.sum_filter_add_sum_filter_not F (fun j => j < z) (fun j => (2 * z).choose j),
          ← Finset.sum_filter_add_sum_filter_not (F.filter (fun j => ¬ j < z)) (fun j => j = z)
            (fun j => (2 * z).choose j), e1, e2, add_assoc]
    have hmid : F.filter (fun j => j = z) = {z} := by
      ext j
      simp only [Finset.mem_filter, Finset.mem_singleton, hF, Finset.mem_range]
      constructor
      · rintro ⟨_, rfl⟩; rfl
      · rintro rfl; exact ⟨⟨by omega, by simp⟩, rfl⟩
    have hlow : ∑ j ∈ F.filter (fun j => j < z), (2 * z).choose j
        = ∑ k ∈ Icc 1 (z / n), (2 * z).choose (z - k * n) := by
      refine (Finset.sum_nbij' (fun k => z - k * n) (fun j => (z - j) / n) ?_ ?_ ?_ ?_ ?_).symm
      · intro k hk
        obtain ⟨hk1, hkn⟩ := hkz k hk
        have hmpos : 0 < k * n := Nat.mul_pos hk1 hn
        set m := k * n with hm
        simp only [Finset.mem_filter, hF, Finset.mem_range]
        refine ⟨⟨by omega, ?_⟩, by omega⟩
        have hcast : ((z - m : ℕ) : ℤ) = (z : ℤ) - (m : ℕ) := by
          push_cast [Nat.cast_sub hkn]; ring
        rw [hcast]
        exact ⟨-(k : ℤ), by rw [hm]; push_cast; ring⟩
      · intro j hj
        have hjz : j < z := (Finset.mem_filter.1 hj).2
        obtain ⟨c, hcpos, hc⟩ := hbelow j (Finset.mem_filter.1 hj).1 hjz
        have hdiv : (z - j) / n = c := by rw [hc, Nat.mul_div_cancel_left _ hn]
        have hcz : c * n ≤ z := by rw [mul_comm, ← hc]; omega
        rw [hdiv, Finset.mem_Icc]
        exact ⟨hcpos, (Nat.le_div_iff_mul_le hn).2 hcz⟩
      · intro k hk
        obtain ⟨hk1, hkn⟩ := hkz k hk
        set m := k * n with hm
        have h1 : z - (z - m) = m := by omega
        rw [h1, hm, Nat.mul_div_cancel _ hn]
      · intro j hj
        have hjz : j < z := (Finset.mem_filter.1 hj).2
        obtain ⟨c, hcpos, hc⟩ := hbelow j (Finset.mem_filter.1 hj).1 hjz
        have hdiv : (z - j) / n = c := by rw [hc, Nat.mul_div_cancel_left _ hn]
        have hcz : n * c ≤ z := by rw [← hc]; omega
        rw [hdiv, mul_comm c n]
        omega
      · intro k _
        rfl
    have hhigh : ∑ j ∈ F.filter (fun j => z < j), (2 * z).choose j
        = ∑ k ∈ Icc 1 (z / n), (2 * z).choose (z - k * n) := by
      refine (Finset.sum_nbij' (fun k => z + k * n) (fun j => (j - z) / n) ?_ ?_ ?_ ?_ ?_).symm
      · intro k hk
        obtain ⟨hk1, hkn⟩ := hkz k hk
        have hmpos : 0 < k * n := Nat.mul_pos hk1 hn
        set m := k * n with hm
        simp only [Finset.mem_filter, hF, Finset.mem_range]
        refine ⟨⟨by omega, ?_⟩, by omega⟩
        exact ⟨(k : ℤ), by rw [hm]; push_cast; ring⟩
      · intro j hj
        have hjz : z < j := (Finset.mem_filter.1 hj).2
        obtain ⟨c, hcpos, hc⟩ := habove j (Finset.mem_filter.1 hj).1 hjz
        have hdiv : (j - z) / n = c := by rw [hc, Nat.mul_div_cancel_left _ hn]
        have hj2 : j ≤ 2 * z := by
          have := (Finset.mem_filter.1 hj).1
          simp only [hF, Finset.mem_filter, Finset.mem_range] at this
          omega
        have hcz : c * n ≤ z := by rw [mul_comm, ← hc]; omega
        rw [hdiv, Finset.mem_Icc]
        exact ⟨hcpos, (Nat.le_div_iff_mul_le hn).2 hcz⟩
      · intro k hk
        obtain ⟨hk1, hkn⟩ := hkz k hk
        set m := k * n with hm
        have h1 : z + m - z = m := by omega
        rw [h1, hm, Nat.mul_div_cancel _ hn]
      · intro j hj
        have hjz : z < j := (Finset.mem_filter.1 hj).2
        obtain ⟨c, hcpos, hc⟩ := habove j (Finset.mem_filter.1 hj).1 hjz
        have hdiv : (j - z) / n = c := by rw [hc, Nat.mul_div_cancel_left _ hn]
        have hcz : n * c ≤ j - z := by rw [← hc]
        rw [hdiv, mul_comm c n]
        omega
      · intro k hk
        obtain ⟨hk1, hkn⟩ := hkz k hk
        have h2 : 2 * z - (z + k * n) = z - k * n := by
          set m := k * n with hm
          omega
        rw [← h2, Nat.choose_symm (by (set m := k * n with hm); omega : z + k * n ≤ 2 * z)]
    rw [hsplit, hmid, hlow, hhigh, Finset.sum_singleton]
    ring
  have h2c : (2 : ℂ) * (∑ k ∈ Finset.Icc 1 (z / n), ((2 * z).choose (z - k * n) : ℂ))
      + ((2 * z).choose z : ℂ)
      = ∑ j ∈ Finset.filter (fun j : ℕ => (n : ℤ) ∣ ((j : ℤ) - (z : ℤ)))
          (Finset.range (2 * z + 1)), ((2 * z).choose j : ℂ) := by
    exact_mod_cast congrArg (fun m : ℕ => (m : ℂ)) hstep2
  have hn0 : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hn.ne'
  rw [hstep1, ← h2c]
  field_simp
  ring
