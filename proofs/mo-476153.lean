import OMAStatements.S_mo_476153
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_476153.main := by
  intro E _ _
  exact ⟨isCompactOperator_zero, fun f g hf hg => hf.add hg,
    fun f u hf => ⟨hf.comp_clm u, hf.clm_comp u⟩⟩
