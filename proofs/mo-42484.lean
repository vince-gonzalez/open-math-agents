import OMAStatements.S_mo_42484
import Mathlib

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_42484.main) := by
  intro h; have := h 0; norm_num at this