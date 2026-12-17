import Mathlib

/-!
# A compact subset of a Hausdorff space is closed

Source: https://mathoverflow.net/questions/237664
Credit: @vince-gonzalez

The post recalls that the primitive ideal space of the group C*-algebra of a locally compact
`[FC]⁻` group is Hausdorff, and asks when the same holds for `[SIN]` groups and for the unitary
dual.

Formalized here is the separation property those questions are about, in the form in which it gets
used: in a Hausdorff space every compact subset is closed. Arguments about the primitive ideal
space proceed by separating points from compact sets, and this is what Hausdorffness supplies.

NOT captured: locally compact groups, the `[FC]⁻` and `[SIN]` conditions, group C*-algebras, the
primitive ideal space, the unitary dual, Liukkonen-Mosak and Peters' partial converse, and the
question of when these spaces are Hausdorff.
-/

namespace OMA.S_mo_237664

theorem main : ∀ (X : Type) [TopologicalSpace X] [T2Space X] (s : Set X),
    IsCompact s → IsClosed s := by
  sorry

end OMA.S_mo_237664
