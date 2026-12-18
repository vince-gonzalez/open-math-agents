import OMAStatements.S_mo_32810
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_32810.main := by
  intro K V _ _ _ f μ x
  exact Module.End.mem_eigenspace_iff
