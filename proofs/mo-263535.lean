import OMAStatements.S_mo_263535
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_263535.main := by
  intro n G _ h
  have h1 := G.sum_degrees_eq_twice_card_edges
  simp only [h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at h1
  have h3 : Even (3 * n) := ⟨G.edgeFinset.card, by omega⟩
  rcases Nat.even_mul.mp h3 with h3 | hn
  · exact absurd h3 (by decide)
  · exact hn
