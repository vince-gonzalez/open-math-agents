import OMAStatements.S_mo_146966
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_146966.main := by
  intro α f h
  have := h
  exact Ultrafilter.exists_le f
