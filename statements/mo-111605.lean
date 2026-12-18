import Mathlib

/-!
# Composing functors composes their actions on objects

Source: https://mathoverflow.net/questions/111605
Credit: @vince-gonzalez

Having worked with group schemes through their functors of points, the post asks whether algebraic
cycles and intersection theory admit a functor-of-points treatment as well.

Formalized here is the composition law such an approach relies on: the composite of two functors
sends an object to the second functor applied to the image under the first. The functor of points
is a functor out of a category of rings, and composing it with another construction — a cycle class
map, say — is read off exactly this way.

NOT captured: there is no scheme, no group scheme, no algebraic cycle, no Chow group and no
intersection product; there is no functor of points in particular, only an arbitrary pair of
functors between arbitrary categories. The post's question about whether the approach extends is
not addressed.
-/

namespace OMA.S_mo_111605

theorem main : ∀ (C D E : Type) [CategoryTheory.Category C] [CategoryTheory.Category D]
    [CategoryTheory.Category E] (F : CategoryTheory.Functor C D)
    (G : CategoryTheory.Functor D E) (X : C),
    (F.comp G).obj X = G.obj (F.obj X) := by
  sorry

end OMA.S_mo_111605
