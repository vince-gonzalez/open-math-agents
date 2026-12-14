import Mathlib

/-!
The question asks about Kenjiro Shoda's notion of the algebraic closure of a general algebraic system,
of which (by Lambek's remark) the injective hull of a module is a special case. The model case is the
algebraic closure of a field: every field `K` has an extension that is algebraically closed and
algebraic over `K`. This file states that.

Not stated here: Shoda's definitions, the injective hull, uniqueness of the closure, or any result of
Shoda's papers.

Source: https://mathoverflow.net/questions/283095
-/

namespace OMA.S_mo_283095

theorem main :
    ∀ (K : Type) [Field K],
      IsAlgClosed (AlgebraicClosure K) ∧ Algebra.IsAlgebraic K (AlgebraicClosure K) := by
  sorry

end OMA.S_mo_283095
