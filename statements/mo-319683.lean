import Mathlib

/-!
# A linear isometry preserves the norm

Source: https://mathoverflow.net/questions/319683
Credit: @vince-gonzalez

The post has a group acting faithfully by isometries on a separable infinite dimensional Hilbert
space with closed orbits and finite dimensional quotient, and asks whether the group can be
topologized as an infinite dimensional Lie group.

Formalized here is what acting by linear isometries amounts to: a linear isometric equivalence of an
inner product space preserves the norm of every vector. This is the condition that places the group
inside the isometry group of the space, which is where any topology on it would be inherited from.

NOT captured: the group action and its faithfulness, separability and infinite dimensionality,
closed orbits, the quotient and its Riemannian structure, and the Lie group topology and Lie algebra
the post asks for.
-/

namespace OMA.S_mo_319683

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (e : E ≃ₗᵢ[ℝ] E) (x : E), ‖e x‖ = ‖x‖ := by
  sorry

end OMA.S_mo_319683
