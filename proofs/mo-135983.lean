import OMAStatements.S_mo_135983
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_135983.main := by
  intro n
  exact Even.neg_one_pow ⟨n, by ring⟩
