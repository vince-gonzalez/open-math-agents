import OMAStatements.S_mo_490216
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_490216.main := by
  intro X _ s f hs hne hcont
  obtain ⟨x, hx, hmax⟩ := hs.exists_isMaxOn hne hcont
  exact ⟨x, hx, fun y hy => hmax hy⟩
