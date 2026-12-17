import OMAStatements.S_mo_262506
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_262506.main := by
  intro G _ H
  exact ⟨Subgroup.le_normalizer, fun g => Subgroup.mem_normalizer_iff⟩
