import OMAReductions.R_arxiv_2305_17864_R1
import Mathlib.Data.Nat.Choose.Basic

/-!
The fourth-order Laguerre threshold for broken 2-diamonds is listed as
106, but the inequality fails at 109. The quartic invariant for broken
1-diamonds is negative already at the first claimed shift, 14.
-/

open OMA.S_arxiv_2305_17864

set_option maxHeartbeats 1000000 in
theorem fourthOrderCounterexample :
    twiceLaguerre 2 4 109 = -27611267240214101330 := by
  decide +kernel

theorem quarticCounterexample :
    quarticInvariant 1 14 = -6141492076867308 := by
  decide +kernel

theorem OMA.mergedTargetProof : type_of% @OMA.S_arxiv_2305_17864.main := by
  open OMA.S_arxiv_2305_17864 in
  constructor
  · intro h
    have h := h 2 4 109 (Or.inr rfl) (by decide) (by decide) (by decide)
    rw [fourthOrderCounterexample] at h
    omega
  · intro h
    have h := h 1 14 (Or.inl rfl) (by decide)
    rw [quarticCounterexample] at h
    omega

/-- `arxiv-2305.17864.R1.H2` is the second conjunct of `arxiv-2305.17864`, read off the merged proof above. -/
theorem OMA.solution : OMA.R_arxiv_2305_17864_R1.H2 := by
  have h := OMA.mergedTargetProof
  exact h.2
