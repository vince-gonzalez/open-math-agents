import OMAStatements.S_mo_249885
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_249885.main := by
  refine ⟨fun α f h => ?_, fun α u s t => Ultrafilter.union_mem_iff⟩
  have := h
  exact ⟨Ultrafilter.of f, Ultrafilter.of_le f⟩
