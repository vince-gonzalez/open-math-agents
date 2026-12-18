import OMAStatements.S_mo_104623
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_104623.main := by
  intro α _ μ s t
  exact MeasureTheory.measure_union_le s t
