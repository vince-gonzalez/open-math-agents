import OMAStatements.S_wp_square_packing_in_a_square

open Finset in
theorem OMA.solution : type_of% @OMA.S_wp_square_packing_in_a_square.main := by
  classical
  intro a
  constructor
  · rintro ⟨p, hin, hsep⟩
    by_contra hlt
    push_neg at hlt
    have hb : ∀ i : Fin 12, 0 ≤ (p i).1 ∧ (p i).1 ≤ a - 1 ∧ 0 ≤ (p i).2 ∧ (p i).2 ≤ a - 1 := by
      intro i
      obtain ⟨h1, h2, h3, h4⟩ := hin i
      exact ⟨h1, by linarith, h3, by linarith⟩
    have ha1 : (1 : ℝ) ≤ a := by
      have h := hb 0
      linarith [h.1, h.2.1]
    set t : ℝ := (a - 1) / 3 with htdef
    have ht0 : 0 ≤ t := by rw [htdef]; linarith
    have ht1 : t < 1 := by rw [htdef]; linarith
    have h3t : 3 * t = a - 1 := by rw [htdef]; ring
    have hcell : ∀ x y : ℝ, 0 ≤ x → x ≤ 3 * t → 0 ≤ y → y ≤ 3 * t →
        (if x < t then (0 : Fin 3) else if x < 2 * t then 1 else 2)
          = (if y < t then (0 : Fin 3) else if y < 2 * t then 1 else 2) → |x - y| < 1 := by
      intro x y hx0 hx3 hy0 hy3 h
      split_ifs at h
      all_goals
        first
          | exact absurd h (by decide)
          | (rw [abs_sub_lt_iff]; constructor <;> linarith)
    obtain ⟨i, -, j, -, hij, heq⟩ :=
      Finset.exists_ne_map_eq_of_card_lt_of_maps_to
        (s := (univ : Finset (Fin 12))) (t := (univ : Finset (Fin 3 × Fin 3)))
        (f := fun i =>
          ((if (p i).1 < t then (0 : Fin 3) else if (p i).1 < 2 * t then 1 else 2),
           (if (p i).2 < t then (0 : Fin 3) else if (p i).2 < 2 * t then 1 else 2)))
        (by simp) (fun i _ => mem_univ _)
    have hx := congrArg Prod.fst heq
    have hy := congrArg Prod.snd heq
    simp only at hx hy
    obtain ⟨hi0, hi3, hi0', hi3'⟩ := hb i
    obtain ⟨hj0, hj3, hj0', hj3'⟩ := hb j
    rcases hsep i j hij with h | h
    · exact absurd (hcell _ _ hi0 (by linarith) hj0 (by linarith) hx) (not_lt.mpr h)
    · exact absurd (hcell _ _ hi0' (by linarith) hj0' (by linarith) hy) (not_lt.mpr h)
  · intro ha
    have key : ∀ m n : ℕ, m ≠ n → (1 : ℝ) ≤ |(m : ℝ) - (n : ℝ)| := by
      intro m n h
      have hz : ((m : ℤ) - (n : ℤ)) ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast h)
      have h1 : (1 : ℤ) ≤ |(m : ℤ) - (n : ℤ)| := Int.one_le_abs hz
      have h2 : ((1 : ℤ) : ℝ) ≤ ((|(m : ℤ) - (n : ℤ)| : ℤ) : ℝ) := by exact_mod_cast h1
      push_cast at h2
      exact h2
    refine ⟨fun i => (((((i : ℕ) % 4 : ℕ) : ℝ)), ((((i : ℕ) / 4 : ℕ) : ℝ))), ?_, ?_⟩
    · intro i
      have hlt : (i : ℕ) < 12 := i.isLt
      have h4 : (i : ℕ) % 4 ≤ 3 := by omega
      have h5 : (i : ℕ) / 4 ≤ 2 := by omega
      have h4' : ((((i : ℕ) % 4 : ℕ)) : ℝ) ≤ 3 := by exact_mod_cast h4
      have h5' : ((((i : ℕ) / 4 : ℕ)) : ℝ) ≤ 2 := by exact_mod_cast h5
      refine ⟨Nat.cast_nonneg _, by linarith, Nat.cast_nonneg _, by linarith⟩
    · intro i j hij
      have hlti : (i : ℕ) < 12 := i.isLt
      have hltj : (j : ℕ) < 12 := j.isLt
      have hne : (i : ℕ) % 4 ≠ (j : ℕ) % 4 ∨ (i : ℕ) / 4 ≠ (j : ℕ) / 4 := by
        by_contra hc
        push_neg at hc
        exact hij (Fin.ext (by omega))
      rcases hne with h | h
      · exact Or.inl (key _ _ h)
      · exact Or.inr (key _ _ h)
