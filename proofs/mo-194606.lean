import OMAStatements.S_mo_194606

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_194606.main) := by
  intro h
  have h41 : Nat.Prime 41 := by norm_num
  have hc : Nat.count Nat.Prime 41 = 12 := by decide
  have hnth : Nat.nth Nat.Prime 12 = 41 := by simpa [hc] using Nat.nth_count h41
  have hp : primorial 41 = 304250263527210 := by decide
  have h13 := h 13 (by norm_num)
  rw [show (13 : ℕ) - 1 = 12 from rfl, hnth, hp] at h13
  norm_num at h13
