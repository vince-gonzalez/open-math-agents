import OMAStatements.S_mo_112558
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_112558.main := by
  intro ι R S _ _ _ A _ i j gi gj hi hj
  exact SetLike.mul_mem_graded hi hj
