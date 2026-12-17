import OMAStatements.S_mo_504531
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_504531.main := by
  intro G M _ _ m
  exact MulAction.mem_stabilizer_iff.mpr (one_smul G m)
