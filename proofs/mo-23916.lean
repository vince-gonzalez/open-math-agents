import OMAStatements.S_mo_23916

set_option maxHeartbeats 2000000 in
theorem OMA.solution : type_of% @OMA.S_mo_23916.main := by
  have hp : Nat.Prime 622301 := by norm_num
  have hcop : Nat.Coprime 113317 622301 :=
    Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd hp).mpr (by norm_num))
  have hferm : 113317 ^ 622300 ≡ 1 [MOD 622301] := by
    have h := Nat.ModEq.pow_totient hcop
    rwa [Nat.totient_prime hp] at h
  have hf : 113317 ^ 622300 % 622301 = 1 % 622301 := hferm
  have hval : 113317 ^ 86500 % 622301 = 151627 := by decide +kernel
  have hmod : 202000 ^ 102007 % 622300 = 86500 := by decide +kernel
  obtain ⟨q, hq⟩ : ∃ q, 202000 ^ 102007 = 622300 * q + 86500 := by
    refine ⟨202000 ^ 102007 / 622300, ?_⟩
    have h := Nat.div_add_mod (202000 ^ 102007) 622300
    rw [hmod] at h
    exact h.symm
  rw [hq, pow_add, pow_mul, Nat.mul_mod, Nat.pow_mod, hf, hval]
  norm_num
