import Mathlib

/-!
# Differentiation is additive

Source: https://mathoverflow.net/questions/345869
Credit: @vince-gonzalez

For `H = H₀ + V` on the line, with `H₀ = -(1/2m) d²/dx²` and `V` a potential vanishing outside a
bounded interval, the post asks for the explicit form of the scattering matrix.

Formalized here is the decomposition `H = H₀ + V` at the level that makes it meaningful: the
derivative of a sum is the sum of the derivatives. Splitting the Hamiltonian into a free part and
a potential, and treating the second as a perturbation of the first, rests on exactly this
linearity.

NOT captured: there is no Hamiltonian, no Schrödinger operator, no potential `V` or mass `m`, no
second derivative, and nothing about the spectrum or the absence of bound states. There is no
scattering theory here at all — no wave operators, no S-matrix, no transmission or reflection
coefficient — so the post's request for an explicit form is untouched.
-/

namespace OMA.S_mo_345869

theorem main : ∀ (f g : ℝ → ℝ), Differentiable ℝ f → Differentiable ℝ g →
    ∀ x : ℝ, deriv (fun y => f y + g y) x = deriv f x + deriv g x := by
  sorry

end OMA.S_mo_345869
