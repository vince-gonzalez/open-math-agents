import Mathlib

/-!
# The chain rule

Source: https://mathoverflow.net/questions/277077
Credit: @vince-gonzalez

The post sets up an Itô equation with coefficients `b` and `σ` and asks how it is matched with the
corresponding Stratonovich equation and how the latter is known to be well defined.

Formalized here is the identity that the Stratonovich integral is built to satisfy: the chain rule
for differentiable maps, that the derivative of a composition is the composition of the derivatives.
Stratonovich calculus is characterized by obeying this rule, and the correction term relating the
two equations is exactly the amount by which the Itô integral fails it.

NOT captured: probability spaces and filtrations, Brownian motion, stochastic differentials, the
Itô and Stratonovich integrals, the correction term, and the well-definedness of the Stratonovich
equation the post asks about.
-/

namespace OMA.S_mo_277077

theorem main : ∀ (E F G : Type) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [NormedAddCommGroup G] [NormedSpace ℝ G]
    (f : E → F) (g : F → G) (f' : E →L[ℝ] F) (g' : F →L[ℝ] G) (x : E),
    HasFDerivAt f f' x → HasFDerivAt g g' (f x) →
    HasFDerivAt (g ∘ f) (g'.comp f') x := by
  sorry

end OMA.S_mo_277077
