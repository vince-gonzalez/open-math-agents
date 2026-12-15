import OMAStatements.S_wp_gillies_conjecture_on_the_distribution_of_prime_divisors_of_mersenne_numbers

theorem OMA.solution :
    type_of% @OMA.S_wp_gillies_conjecture_on_the_distribution_of_prime_divisors_of_mersenne_numbers.main := by
  intro p q hp hp2 hq hdvd
  haveI : Fact q.Prime := ⟨hq⟩
  rw [mersenne] at hdvd
  have hpow : 1 ≤ 2 ^ p := Nat.one_le_pow p 2 (by norm_num)
  have hmod : (2 ^ p - 1) % 2 = 1 := by
    obtain ⟨k, hk⟩ : (2 : ℕ) ∣ 2 ^ p := dvd_pow_self 2 hp.pos.ne'
    omega
  have hq2 : q ≠ 2 := by
    rintro rfl
    obtain ⟨k, hk⟩ := hdvd
    omega
  have hcast : (2 : ZMod q) ^ p = 1 := by
    have h1 : (2 ^ p : ℕ) ≡ 1 [MOD q] := ((Nat.modEq_iff_dvd' hpow).mpr hdvd).symm
    have h2 := (ZMod.natCast_eq_natCast_iff _ _ _).mpr h1
    push_cast at h2
    exact h2
  have h2ne : (2 : ZMod q) ≠ 0 := by
    intro h0
    rw [h0, zero_pow hp.pos.ne'] at hcast
    exact zero_ne_one hcast
  have hord : orderOf (2 : ZMod q) = p := by
    rcases hp.eq_one_or_self_of_dvd _ (orderOf_dvd_of_pow_eq_one hcast) with h1 | h1
    · exfalso
      have h3 : ((2 : ℕ) : ZMod q) = ((1 : ℕ) : ZMod q) := by
        push_cast
        exact orderOf_eq_one_iff.mp h1
      have h5 : q ∣ 1 :=
        (Nat.modEq_iff_dvd' (by norm_num)).mp
          ((ZMod.natCast_eq_natCast_iff _ _ _).mp h3).symm
      have h6 := Nat.le_of_dvd one_pos h5
      have h7 := hq.two_le
      omega
    · exact h1
  have hpq : p ∣ q - 1 := by
    rw [← hord]
    exact orderOf_dvd_of_pow_eq_one (ZMod.pow_card_sub_one_eq_one h2ne)
  have hqodd : q % 2 = 1 := Nat.odd_iff.mp (hq.odd_of_ne_two hq2)
  have hq2le := hq.two_le
  have h2d : 2 ∣ q - 1 := by omega
  have hcop : Nat.Coprime 2 p := (Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2)
  have hmul : 2 * p ∣ q - 1 := Nat.Coprime.mul_dvd_of_dvd_of_dvd hcop h2d hpq
  refine ⟨hmul, ?_⟩
  have hle := Nat.le_of_dvd (by omega) hmul
  omega