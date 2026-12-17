import Mathlib

/-!
# Multiplication of continuous functions is pointwise

Source: https://mathoverflow.net/questions/435239
Credit: @vince-gonzalez

For a compact Hausdorff `X`, every `T ∈ C(X, ℓ²(ℕ))` induces a `C(X)`-Fredholm operator, and the
post asks how that fits with the Atiyah–Jänich theorem identifying the space of Fredholm operators
with `K⁰`.

Formalized here is the algebra structure on `C(X, ℝ)` that `C(X)`-linearity is stated against:
multiplication is pointwise, `(f * g) x = f x * g x`. A `C(X)`-Fredholm operator is one that is
linear over this ring, so the ring's operations being computed pointwise is what makes the
coefficient-wise statements mean anything.

NOT captured: nothing is compact or Hausdorff here, the target is `ℝ` rather than `ℓ²(ℕ)`, and
there is no operator, no Fredholm property, no index, no `K⁰` and no Atiyah–Jänich theorem. Only
the pointwise formula for the product is stated.
-/

namespace OMA.S_mo_435239

theorem main : ∀ (X : Type) [TopologicalSpace X] (f g : C(X, ℝ)) (x : X),
    (f * g) x = f x * g x := by
  sorry

end OMA.S_mo_435239
