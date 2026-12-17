import OMAStatements.S_mo_449300
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_449300.main := by
  refine ⟨Cardinal.aleph0_lt_continuum, ?_⟩
  simpa using Cardinal.not_countable_real
