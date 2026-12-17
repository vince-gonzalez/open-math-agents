import Mathlib

/-!
# The inclusion of a submodule is injective

Source: https://mathoverflow.net/questions/454335
Credit: @vince-gonzalez

A module `X` is quasi-injective when every homomorphism `h : A → X` from a submodule `A ⊆ X`
extends to an endomorphism of `X`. The post draws the analogy with extensible Banach spaces,
where every operator from a subspace into the space extends to the whole space, and asks how far
the analogy goes.

Formalized here is what makes "extends" meaningful in the first place: the inclusion
`A.subtype : A → X` of a submodule is injective. An extension problem is a problem of filling in
a map along this inclusion, and the inclusion being a monomorphism is why a solution restricts
back to the map one started with.

NOT captured: there is no quasi-injectivity, no homomorphism `h`, no endomorphism and no
extension here. Nothing is a Banach space, there is no operator norm and no extensibility
constant, and the analogy the post asks about is not addressed. Only injectivity of the
inclusion is stated.
-/

namespace OMA.S_mo_454335

theorem main : ∀ (R M : Type) [Ring R] [AddCommGroup M] [Module R M] (A : Submodule R M),
    Function.Injective A.subtype := by
  sorry

end OMA.S_mo_454335
