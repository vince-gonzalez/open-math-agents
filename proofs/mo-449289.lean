import OMAStatements.S_mo_449289

set_option maxHeartbeats 4000000 in
theorem OMA.solution : type_of% @OMA.S_mo_449289.main := by
  refine ⟨?_, ?_, ?_⟩
  · intro n h1 h7
    interval_cases n <;> decide
  · intro n h1 h8
    interval_cases n <;> decide
  · intro n h1 h8
    have hn : n ≤ 3 := by
      by_contra hc
      push_neg at hc
      have h16 : 16 ≤ n * n := Nat.mul_le_mul hc hc
      simp only [OMA.S_mo_449289.f, pow_two] at h8
      omega
    interval_cases n <;> decide
