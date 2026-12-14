import OMAStatements.S_mo_42484
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_42484.main := by
  intro R _ f g n
  refine ⟨Finset.sum_range_sub f n, ?_, ?_, ?_⟩
  · intro G hG
    induction n with
    | zero => simp
    | succ m ih => rw [Finset.sum_range_succ, ← add_assoc, ← ih, ← hG]; ring
  · induction n with
    | zero => simp
    | succ m ih => rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]; ring
  · intro G hG
    induction n with
    | zero => simp
    | succ m ih => rw [Finset.prod_range_succ, hG, ih]; ring
