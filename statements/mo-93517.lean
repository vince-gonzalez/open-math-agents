import Mathlib

/-!
# In a groupoid, the inverse of a morphism is a left inverse

Source: https://mathoverflow.net/questions/93517
Credit: @vince-gonzalez

Every classical Grothendieck topos is equivalent to the topos of sheaves on a localic groupoid, and
the post asks whether the analogous statement holds for `∞`-topoi and localic `∞`-groupoids.

Formalized here is the property that makes a groupoid a groupoid: composing a morphism with its
inverse on the left gives the identity. A localic groupoid is a groupoid internal to locales, and
the invertibility of its morphisms — this identity — is the structure that distinguishes the
representation theorem's input from an arbitrary site.

NOT captured: there is no topos, no `∞`-topos, no locale, no sheaf and no equivalence of
categories; the groupoid here is an ordinary 1-groupoid internal to nothing. The representation
theorem is neither stated nor used, and the post's question about the `∞`-case is untouched.
-/

namespace OMA.S_mo_93517

theorem main : ∀ (C : Type) [CategoryTheory.Groupoid C] (X Y : C) (f : X ⟶ Y),
    CategoryTheory.CategoryStruct.comp (CategoryTheory.Groupoid.inv f) f
      = CategoryTheory.CategoryStruct.id Y := by
  sorry

end OMA.S_mo_93517
