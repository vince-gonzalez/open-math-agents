import OMAStatements.S_wp_tammes_problem_for_numbers_of_nodes_greater_than_14_except_24

open OMA.S_wp_tammes_problem_for_numbers_of_nodes_greater_than_14_except_24

set_option maxHeartbeats 1000000 in
theorem OMA.solution : type_of% @OMA.S_wp_tammes_problem_for_numbers_of_nodes_greater_than_14_except_24.main := by
  classical
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hnn : (0:ℝ) ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
  have hz : ∀ a b c d : ℤ, (a : ℝ) + b * Real.sqrt 2 = (c : ℝ) + d * Real.sqrt 2 → a = c ∧ b = d := by
    intro a b c d h
    by_cases hbd : b = d
    · subst hbd
      refine ⟨?_, rfl⟩
      have hac : (a : ℝ) = (c : ℝ) := by linarith
      exact_mod_cast hac
    · exfalso
      have hbd' : ((b - d : ℤ) : ℝ) ≠ 0 := by
        have : (b : ℝ) - (d : ℝ) ≠ 0 := sub_ne_zero.mpr (fun hc => hbd (by exact_mod_cast hc))
        push_cast
        exact this
      have hh : Real.sqrt 2 = ((c - a : ℤ) : ℝ) / ((b - d : ℤ) : ℝ) := by
        field_simp
        push_cast
        push_cast at h
        linarith
      exact irrational_sqrt_two.ne_rational (c - a) (b - d) hh
  have hFinj : Function.Injective
      (fun v : (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) =>
        ((((v.1.1 : ℝ) + (v.1.2 : ℝ) * Real.sqrt 2) / 2,
          (((v.2.1.1 : ℝ) + (v.2.1.2 : ℝ) * Real.sqrt 2) / 2,
           ((v.2.2.1 : ℝ) + (v.2.2.2 : ℝ) * Real.sqrt 2) / 2)) : Point)) := by
    rintro ⟨⟨a1, b1⟩, ⟨a2, b2⟩, ⟨a3, b3⟩⟩ ⟨⟨c1, d1⟩, ⟨c2, d2⟩, ⟨c3, d3⟩⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨e1, e2, e3⟩ := h
    obtain ⟨p1, q1⟩ := hz a1 b1 c1 d1 (by linarith)
    obtain ⟨p2, q2⟩ := hz a2 b2 c2 d2 (by linarith)
    obtain ⟨p3, q3⟩ := hz a3 b3 c3 d3 (by linarith)
    subst p1; subst q1; subst p2; subst q2; subst p3; subst q3
    rfl
  refine ⟨(({((2, 0), (0, 0), (0, 0)),
      (((-2), 0), (0, 0), (0, 0)),
      ((0, 0), (2, 0), (0, 0)),
      ((0, 0), ((-2), 0), (0, 0)),
      ((0, 0), (0, 0), (2, 0)),
      ((0, 0), (0, 0), ((-2), 0)),
      ((0, 1), (0, 1), (0, 0)),
      ((0, 1), (0, (-1)), (0, 0)),
      ((0, (-1)), (0, 1), (0, 0)),
      ((0, (-1)), (0, (-1)), (0, 0)),
      ((0, 1), (0, 0), (0, 1)),
      ((0, 1), (0, 0), (0, (-1))),
      ((0, (-1)), (0, 0), (0, 1)),
      ((0, (-1)), (0, 0), (0, (-1))),
      ((0, 0), (0, 1), (0, 1)),
      ((0, 0), (0, 1), (0, (-1))),
      ((0, 0), (0, (-1)), (0, 1)),
      ((0, 0), (0, (-1)), (0, (-1)))} : Finset ((ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ))).image
      (fun v : (ℤ × ℤ) × (ℤ × ℤ) × (ℤ × ℤ) =>
        ((((v.1.1 : ℝ) + (v.1.2 : ℝ) * Real.sqrt 2) / 2,
          (((v.2.1.1 : ℝ) + (v.2.1.2 : ℝ) * Real.sqrt 2) / 2,
           ((v.2.2.1 : ℝ) + (v.2.2.2 : ℝ) * Real.sqrt 2) / 2)) : Point))), ?_, ?_, ?_⟩
  · rw [Finset.card_image_of_injective _ hFinj]
    decide
  · intro a ha
    simp only [Finset.mem_image] at ha
    obtain ⟨v, hv, rfl⟩ := ha
    fin_cases hv <;> simp only [dot] <;> push_cast <;> nlinarith [h2, hnn]
  · intro a ha b hb hne
    simp only [Finset.mem_image] at ha hb
    obtain ⟨u, hu, rfl⟩ := ha
    obtain ⟨v, hv, rfl⟩ := hb
    fin_cases hu <;> fin_cases hv <;>
      first
        | exact absurd rfl hne
        | (simp only [chordSq]; push_cast; nlinarith [h2, hnn])
