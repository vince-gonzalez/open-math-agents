import OMAReductions.R_oeis_a306861_R1

theorem OMA.solution : OMA.R_oeis_a306861_R1.H2 := by
  intro d k hd
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hd
  have hpos : 1 ≤ 10 ^ m := Nat.one_le_pow _ _ (by norm_num)
  have hkpos : 1 ≤ 10 ^ k := Nat.one_le_pow _ _ (by norm_num)
  have hM : 10 ^ (3 + m) / 8 = 125 * 10 ^ m := by
    rw [show (10:ℕ) ^ (3 + m) = 1000 * 10 ^ m by ring]
    omega
  have hlen : (Nat.digits 10 (10 ^ (3 + m) / 8 - 1)).length = 3 + m := by
    rw [hM, Nat.digits_len 10 _ (by norm_num) (by omega)]
    have e2 : (10:ℕ) ^ (m + 2) = 100 * 10 ^ m := by ring
    have e3 : (10:ℕ) ^ (m + 2 + 1) = 1000 * 10 ^ m := by ring
    have hlog : Nat.log 10 (125 * 10 ^ m - 1) = m + 2 := by
      rw [Nat.log_eq_iff (Or.inl (by omega))]
      constructor <;> omega
    omega
  have hmod9 : ∀ j : ℕ, 10 ^ j % 9 = 1 := by
    intro j
    induction j with
    | zero => norm_num
    | succ n ih =>
      have h10 : 10 ^ (n + 1) = 10 ^ n * 10 := pow_succ 10 n
      omega
  have hR : 9 * OMA.S_oeis_a306861.repunit k + 1 = 10 ^ k := by
    have h := hmod9 k
    unfold OMA.S_oeis_a306861.repunit
    omega
  unfold OMA.S_oeis_a306861.wrap
  rw [hlen, hM, show (10:ℕ) ^ (3 + m + k) = 1000 * 10 ^ m * 10 ^ k by ring]
  have h1 : 1 ≤ 125 * 10 ^ m := Nat.one_le_iff_ne_zero.mpr (by positivity)
  have h2 : 1 ≤ 125 * 10 ^ m * 10 ^ k := Nat.one_le_iff_ne_zero.mpr (by positivity)
  have hRz : (9 : ℤ) * (OMA.S_oeis_a306861.repunit k : ℤ) + 1 = (10 : ℤ) ^ k := by
    exact_mod_cast hR
  zify [h1, h2]
  rw [← hRz]
  ring
