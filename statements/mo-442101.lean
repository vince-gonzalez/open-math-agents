import Mathlib

/-!
# A functor preserves identity morphisms

Source: https://mathoverflow.net/questions/442101
Credit: @vince-gonzalez

A framed extended TQFT of dimension `n` with values in a symmetric monoidal `n`-category `𝒞` is a
symmetric monoidal functor out of the bordism category, and the post asks about the status of the
cobordism hypothesis classifying them.

Formalized here is the functor axiom every such TQFT must satisfy: a functor sends an identity
morphism to an identity morphism. A TQFT assigns to the trivial bordism on a manifold the identity
map on its invariant, and that is this axiom instantiated at the bordism category.

NOT captured: there is no bordism category, no manifold, no framing, no monoidal or symmetric
monoidal structure, and no `n`-category — the functor here is between ordinary 1-categories. There
is no fully dualizable object and no classification, so the cobordism hypothesis itself is entirely
absent.
-/

namespace OMA.S_mo_442101

theorem main : ∀ (C D : Type) [CategoryTheory.Category C] [CategoryTheory.Category D]
    (F : CategoryTheory.Functor C D) (X : C),
    F.map (CategoryTheory.CategoryStruct.id X) = CategoryTheory.CategoryStruct.id (F.obj X) := by
  sorry

end OMA.S_mo_442101
