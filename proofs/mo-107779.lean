import OMAStatements.S_mo_107779
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_107779.main := by
  constructor
  · intro x; simp [Int.fract_add_one]
  · intro x
    have h0 := Int.fract_nonneg x
    have h1 := Int.fract_lt_one x
    rw [abs_le]
    constructor <;> linarith
