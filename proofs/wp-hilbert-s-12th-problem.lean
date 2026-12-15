import OMAStatements.S_wp_hilbert_s_12th_problem

theorem OMA.solution : type_of% @OMA.S_wp_hilbert_s_12th_problem.main := by
  intro L _ _ n _ _
  haveI hgal : IsGalois ℚ L := IsCyclotomicExtension.isGalois {n} ℚ L
  have hζ := IsCyclotomicExtension.zeta_spec n ℚ L
  have hinj := hζ.autToPow_injective ℚ
  haveI : IsMulCommutative (L ≃ₐ[ℚ] L) :=
    ⟨⟨fun a b => hinj (by rw [map_mul, map_mul, mul_comm])⟩⟩
  constructor <;> infer_instance
