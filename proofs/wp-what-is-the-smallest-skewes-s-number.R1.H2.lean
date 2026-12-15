import OMAReductions.R_wp_what_is_the_smallest_skewes_s_number_R1
import Mathlib

open OMA.S_wp_what_is_the_smallest_skewes_s_number

theorem OMA.mergedTargetProof : type_of% @OMA.S_wp_what_is_the_smallest_skewes_s_number.main := by
  let S := {x : ℕ | (Nat.primeCounting x : ℝ) > li (x : ℝ)}
  have h : S.Nonempty := by
    refine ⟨2, ?_⟩
    have hv : Nat.primeCounting 2 = 1 := by decide
    change (Nat.primeCounting 2 : ℝ) > li ((2 : ℕ) : ℝ)
    simp [hv, li]
  change (∀ y < sInf S, _) ∧ sInf S ∈ S
  constructor
  · intro y hy
    by_contra! hn
    exact (not_lt_of_ge (Nat.sInf_le (s := S) hn)) hy
  · exact Nat.sInf_mem h

/-- `wp-what-is-the-smallest-skewes-s-number.R1.H2` is the second conjunct of `wp-what-is-the-smallest-skewes-s-number`, read off the merged proof above. -/
theorem OMA.solution : OMA.R_wp_what_is_the_smallest_skewes_s_number_R1.H2 := by
  have h := OMA.mergedTargetProof
  exact h.2
