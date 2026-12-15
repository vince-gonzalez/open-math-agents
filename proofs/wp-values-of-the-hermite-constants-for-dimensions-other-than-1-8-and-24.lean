import OMAStatements.S_wp_values_of_the_hermite_constants_for_dimensions_other_than_1_8_and_24

open OMA.S_wp_values_of_the_hermite_constants_for_dimensions_other_than_1_8_and_24

theorem OMA.solution : type_of% @OMA.S_wp_values_of_the_hermite_constants_for_dimensions_other_than_1_8_and_24.main := by
  have hdet : |basisMatrix.det| = 2 := by
    unfold basisMatrix
    simp [Matrix.det_fin_three, Matrix.cons_val_two, Matrix.vecHead, Matrix.vecTail] <;> norm_num
  refine ⟨hdet, ?_, by norm_num [latticeNorm], ?_⟩
  · intro u v w h
    have hQ : latticeNorm u v w = 2 * (u ^ 2 + v ^ 2 + w ^ 2 + u * v + u * w + v * w) := by
      unfold latticeNorm
      ring
    have hz0 : 0 ≤ u ^ 2 + v ^ 2 + w ^ 2 + u * v + u * w + v * w := by
      nlinarith [sq_nonneg (u + v), sq_nonneg (u + w), sq_nonneg (v + w)]
    have hne : u ^ 2 + v ^ 2 + w ^ 2 + u * v + u * w + v * w ≠ 0 := by
      intro hz
      have s1 : (u + v) ^ 2 = 0 := by
        nlinarith [sq_nonneg (u + v), sq_nonneg (u + w), sq_nonneg (v + w)]
      have s2 : (u + w) ^ 2 = 0 := by
        nlinarith [sq_nonneg (u + v), sq_nonneg (u + w), sq_nonneg (v + w)]
      have s3 : (v + w) ^ 2 = 0 := by
        nlinarith [sq_nonneg (u + v), sq_nonneg (u + w), sq_nonneg (v + w)]
      have e1 : u + v = 0 := sq_eq_zero_iff.mp s1
      have e2 : u + w = 0 := sq_eq_zero_iff.mp s2
      have e3 : v + w = 0 := sq_eq_zero_iff.mp s3
      rcases h with h | h | h <;> omega
    have hpos : 0 < u ^ 2 + v ^ 2 + w ^ 2 + u * v + u * w + v * w := hz0.lt_of_ne (Ne.symm hne)
    have hone := Int.add_one_le_iff.mpr hpos
    rw [hQ]
    linarith
  · have h2 : ((|basisMatrix.det| : ℤ) : ℝ) = 2 := by
      rw [hdet]
      norm_num
    rw [h2, div_eq_iff (by positivity), ← Real.rpow_add (by norm_num : (0 : ℝ) < 2)]
    norm_num

