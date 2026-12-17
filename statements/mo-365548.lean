import Mathlib

/-!
# Conjugation by an isomorphism respects composition

Source: https://mathoverflow.net/questions/365548
Credit: @vince-gonzalez

Following Lawson–Michelsohn, the Gysin homomorphism of a continuous map `f : Y → X` between
compact manifolds is defined as `f_! = PD_X⁻¹ ∘ f_* ∘ PD_Y`, conjugating the induced map on
homology by the Poincaré duality isomorphisms. The post asks about this definition.

Formalized here is what makes such a conjugate well behaved: for an isomorphism `e` and
endomorphisms `f`, `g` of the target, conjugating the composite gives the composite of the
conjugates. Functoriality of `f_!` in `f` is exactly this fact, with `e` the duality
isomorphism.

NOT captured: there is no manifold, no compactness, no orientation, no homology or cohomology,
and no Poincaré duality — `e` is an arbitrary isomorphism of abelian groups, not a duality map,
and `f`, `g` are arbitrary endomorphisms rather than induced maps. Degree shifts, which are the
subtle part of the Gysin map, do not appear.
-/

namespace OMA.S_mo_365548

theorem main : ∀ (A B : Type) [AddCommGroup A] [AddCommGroup B] (e : A ≃+ B) (f g : B →+ B),
    ∀ a : A, (e.symm (f (g (e a)))) =
      (fun x => e.symm (f (e x))) ((fun x => e.symm (g (e x))) a) := by
  sorry

end OMA.S_mo_365548
