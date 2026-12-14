import OMAStatements.S_mo_364094
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_364094.main := by
  intro n G hc
  constructor
  · intro ha
    have h := (SimpleGraph.isTree_iff_connected_and_card (G := G)).1 ⟨hc, ha⟩
    simpa using h.2
  · intro he
    have h := (SimpleGraph.isTree_iff_connected_and_card (G := G)).2 ⟨hc, by simpa using he⟩
    exact h.isAcyclic
