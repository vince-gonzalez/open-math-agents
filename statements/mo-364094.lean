import Mathlib

/-!
The question asks whether cycles in a bounded-degree graph can be detected in logarithmic space and
linear time at once. A basic fact behind cycle detection by counting: a connected finite graph on `n`
vertices has no cycle exactly when it has `n - 1` edges. This file states that.

Not stated here: anything about space or time complexity, bounded degree, or algorithms.

Source: https://mathoverflow.net/questions/364094
-/

namespace OMA.S_mo_364094

theorem main :
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)), G.Connected →
      (G.IsAcyclic ↔ Nat.card G.edgeSet + 1 = n) := by
  sorry

end OMA.S_mo_364094
