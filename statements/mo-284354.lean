import Mathlib

/-!
# A subset of a finite set is finite

Source: https://mathoverflow.net/questions/284354
Credit: @vince-gonzalez

By an arithmetic scheme the post means a finite type flat regular integral scheme over `Spec ℤ`, and
asks about the finiteness of the étale cohomology of such an `X`.

Formalized here is the inheritance principle every finiteness argument uses: a subset of a finite
set is finite. Finiteness of a cohomology group is typically obtained by exhibiting it inside
something already known to be finite, and this is the step that licenses that move.

NOT captured: there is no scheme, no flatness, no regularity, no `Spec ℤ` and no étale cohomology;
there is no torsion hypothesis, no coefficient sheaf and no comparison theorem. The sets here are
subsets of an arbitrary type, and the post's question about which cohomology groups are finite is
not addressed.
-/

namespace OMA.S_mo_284354

theorem main : ∀ (α : Type) (s t : Set α), t.Finite → s ⊆ t → s.Finite := by
  sorry

end OMA.S_mo_284354
