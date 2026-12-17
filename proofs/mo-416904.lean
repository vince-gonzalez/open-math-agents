import OMAStatements.S_mo_416904
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_416904.main := by
  intro s t h
  exact Finset.card_le_card h
