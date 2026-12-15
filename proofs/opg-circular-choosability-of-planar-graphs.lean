import OMAStatements.S_opg_circular_choosability_of_planar_graphs

theorem OMA.solution : type_of% @OMA.S_opg_circular_choosability_of_planar_graphs.main := by
  classical
  refine ⟨fun p L hL => ?_, ?_⟩
  · have key : ∀ s : Finset (Fin 4), s.card ≤ (s.biUnion L).card := by
      intro s
      rcases s.eq_empty_or_nonempty with rfl | ⟨v, hv⟩
      · simp
      · have h4 : s.card ≤ 4 := by
          have h := Finset.card_le_univ s
          simpa using h
        exact h4.trans ((hL v).trans
          (Finset.card_le_card (Finset.subset_biUnion_of_mem L hv)))
    obtain ⟨f, hinj, hf⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective L).mp key
    exact ⟨f, hf, hinj⟩
  · rintro ⟨c, hc⟩
    have h := Fintype.card_le_of_injective c hc
    simp only [Fintype.card_fin] at h
    omega