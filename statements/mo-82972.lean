import Mathlib

/-!
The question starts from the fact that, with the Axiom of Choice, the cardinals are linearly ordered,
and asks which partial orders of cardinals can occur in ZF without choice. This file states the
choice-side fact: any two cardinals are comparable. (Mathlib works with the Axiom of Choice.)

Not stated here: anything about ZF without choice, antichains of cardinals, or which posets embed into
the cardinals.

Source: https://mathoverflow.net/questions/82972
-/

namespace OMA.S_mo_82972

theorem main : ∀ a b : Cardinal.{0}, a ≤ b ∨ b ≤ a := by
  sorry

end OMA.S_mo_82972
