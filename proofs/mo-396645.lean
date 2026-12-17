import OMAStatements.S_mo_396645
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_396645.main := by
  intro z hz t
  have h1 : (z - (t : ℂ)).im = z.im := by simp
  have h2 : z.im ≤ ‖z - (t : ℂ)‖ := by
    calc z.im ≤ |(z - (t : ℂ)).im| := by rw [h1]; exact le_abs_self _
      _ ≤ ‖z - (t : ℂ)‖ := Complex.abs_im_le_norm _
  refine ⟨h2, fun h => ?_⟩
  have hzero : z.im = 0 := by rw [← h1, h]; simp
  linarith
