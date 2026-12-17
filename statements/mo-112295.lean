import Mathlib

/-!
# A nowhere-vanishing entire function has an entire reciprocal

Source: https://mathoverflow.net/questions/112295
Credit: @vince-gonzalez

The post asks which full rank lattices have a theta function that is zero-free on the complex upper
half plane, and wants a criterion that avoids evaluating a contour integral.

Formalized here is what zero-freeness is worth once it is known: a holomorphic function with no
zeros has a holomorphic reciprocal. This is the step that lets a zero-free theta function be
inverted, divided by, and written as a quotient of eta functions in the way the post's `d = 1`
example is.

NOT captured: lattices and their theta series, the upper half plane — the statement here is for
entire functions on all of `ℂ` — Dedekind eta functions, infinite product representations, and the
criterion for zero-freeness the post is asking for.
-/

namespace OMA.S_mo_112295

theorem main : ∀ (f : ℂ → ℂ), Differentiable ℂ f → (∀ z, f z ≠ 0) →
    Differentiable ℂ (fun z => (f z)⁻¹) := by
  sorry

end OMA.S_mo_112295
