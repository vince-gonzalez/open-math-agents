import Mathlib

/-!
# A vector wedges to zero with itself

Source: https://mathoverflow.net/questions/339212
Credit: @vince-gonzalez

On a smooth manifold `M` one has several structures natural under diffeomorphisms — the
differential graded-commutative algebra `Ω(M)` of forms among them — and the post asks what
algebraic structure characterizes all natural operations between differential operators and forms.

Formalized here is the relation that makes `Ω(M)` graded-commutative: in the exterior algebra a
generator wedges to zero with itself. Every natural operation on forms must respect this relation,
since it is what distinguishes the exterior algebra from the free one and gives `Ω(M)` its grading.

NOT captured: there is no manifold, no differential form, no exterior derivative, no Lie derivative
or contraction, and no differential operator of any kind; naturality under diffeomorphisms cannot
even be expressed here. The post asks for a classification of all such operations, and no
classification is attempted.
-/

namespace OMA.S_mo_339212

theorem main : ∀ (R M : Type) [CommRing R] [AddCommGroup M] [Module R M] (v : M),
    (ExteriorAlgebra.ι R v) * (ExteriorAlgebra.ι R v) = 0 := by
  sorry

end OMA.S_mo_339212
