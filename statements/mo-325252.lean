import Mathlib

/-!
# The action axioms behind an A-valued function on a group

Source: https://mathoverflow.net/questions/325252
Credit: @vince-gonzalez

With `G` a compact Lie group acting on a module `A` by `α`, the post fixes `a ∈ A`, views
`f : g ↦ α_g(a)` as an `A`-valued function on `G`, and asks what its Fourier transform and
inversion formula look like in that generality.

Formalized here is the structure of the map `f` itself: for a homomorphism `ρ` from `G` into
the linear automorphisms of `A`, the identity acts trivially, `ρ 1 a = a`, and the action is
compatible with multiplication, `ρ (g * h) a = ρ g (ρ h a)`. These are exactly the properties
that make `f` equivariant, which is what a Fourier inversion formula for it would exploit.

NOT captured: nothing here is compact or a Lie group, there is no Haar measure, no
integration, no Fourier transform, no matrix coefficients and no inversion formula. `A` is a
bare real module rather than a Banach or topological module, and the post's actual question —
what the transform and inversion look like — is not addressed.
-/

namespace OMA.S_mo_325252

theorem main : ∀ (G A : Type) [Group G] [AddCommGroup A] [Module ℝ A]
    (ρ : G →* (A ≃ₗ[ℝ] A)) (g h : G) (a : A),
    ρ 1 a = a ∧ ρ (g * h) a = ρ g (ρ h a) := by
  sorry

end OMA.S_mo_325252
