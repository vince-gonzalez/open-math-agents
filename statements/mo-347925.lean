import Mathlib

/-!
# A representation is a homomorphism into the general linear group

Source: https://mathoverflow.net/questions/347925
Credit: @vince-gonzalez

The post asks, for the fundamental group of a compact Kähler manifold, which unitary
representations can be deformed to non-unitary ones inside the representation variety.

Formalized here is what the points of that variety are: a representation is a group homomorphism
into the general linear group, so it carries the identity to the identity and products to products.
These are the conditions cutting out the representation variety the post deforms inside.

NOT captured: Kähler manifolds and their fundamental groups, unitarity, the variety structure on the
set of representations, and the deformation question the post is asking.
-/

namespace OMA.S_mo_347925

theorem main : ∀ (G : Type) [Group G] (n : ℕ)
    (φ : G →* Matrix.GeneralLinearGroup (Fin n) ℂ),
    φ 1 = 1 ∧ ∀ g h : G, φ (g * h) = φ g * φ h := by
  sorry

end OMA.S_mo_347925
