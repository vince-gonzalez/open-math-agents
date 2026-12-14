import Mathlib

/-!
The question contrasts how addition and multiplication interact over the integers with how they
interact over a finite field, where the multiplicative group is cyclic. The basic facts it starts from:
for every prime `p` and every `n ≥ 1` there is a field with exactly `p ^ n` elements, and the group of
units of any finite field is cyclic. This file states both.

Not stated here: anything about matrix representations of finite fields, the abc conjecture, or
transferring results from finite fields to the integers.

Source: https://mathoverflow.net/questions/132059
-/

namespace OMA.S_mo_132059

theorem main :
    (∀ (p : ℕ) [Fact p.Prime] (n : ℕ), n ≠ 0 → Nat.card (GaloisField p n) = p ^ n) ∧
    (∀ (F : Type) [Field F] [Finite F], IsCyclic Fˣ) := by
  sorry

end OMA.S_mo_132059
