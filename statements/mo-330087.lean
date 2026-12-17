import Mathlib

/-!
# The identity morphism is a left unit for composition

Source: https://mathoverflow.net/questions/330087
Credit: @vince-gonzalez

Reading Grothendieck's list of his twelve contributions in *Récoltes et Semailles*, the post asks
whether Grothendieck overestimated the importance of topoi.

Formalized here is the first axiom of the categorical language in which a topos is defined:
composing a morphism with the identity on its source leaves it unchanged. A topos is a category
with extra structure, so every statement about topoi rests on the category axioms, of which this
is one.

NOT captured: there is no topos, no site, no sheaf and no Grothendieck topology; the category here
carries no structure beyond being a category. The post's question is a historical and
mathematical judgement which no formal statement could settle, and nothing here speaks to it.
-/

namespace OMA.S_mo_330087

theorem main : ∀ (C : Type) [CategoryTheory.Category C] (X Y : C) (f : X ⟶ Y),
    CategoryTheory.CategoryStruct.comp (CategoryTheory.CategoryStruct.id X) f = f := by
  sorry

end OMA.S_mo_330087
