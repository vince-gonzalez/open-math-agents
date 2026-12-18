import OMAStatements.S_mo_134483
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_134483.main := by
  intro V _ _ n v hn hv
  have h : (n : ℚ) • v = 0 := by rw [Nat.cast_smul_eq_nsmul]; exact hv
  exact (smul_eq_zero.mp h).resolve_left (Nat.cast_ne_zero.mpr hn)
