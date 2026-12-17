import Mathlib

/-!
# Taylor's theorem with Lagrange remainder

Source: https://mathoverflow.net/questions/194869
Credit: @vince-gonzalez

The post takes a smooth proper function on an open subset of `ℝⁿ`, forms its Taylor series at a
point as a formal power series, truncates it at degree `k`, and asks when the function is locally
equivalent to that truncation.

Formalized here is the exact sense in which a function agrees with a truncation of its Taylor series,
in one variable: the difference between `f` and its degree `n` Taylor polynomial equals an
`(n+1)`-st derivative evaluated at an intermediate point, times `(x - x₀)^(n+1)/(n+1)!`. Any
statement that `f` is locally equivalent to `T_(p,k)` has to control this remainder.

NOT captured: several variables, properness, formal power series without convergence assumptions,
the notion of local equivalence up to a diffeomorphism, and the characterization the post asks for.
The statement proved here is one dimensional.
-/

namespace OMA.S_mo_194869

theorem main : ∀ (f : ℝ → ℝ) (x x₀ : ℝ) (n : ℕ), x₀ ≠ x →
    ContDiffOn ℝ n f (Set.uIcc x₀ x) →
    DifferentiableOn ℝ (iteratedDerivWithin n f (Set.uIcc x₀ x)) (Set.uIoo x₀ x) →
    ∃ x' ∈ Set.uIoo x₀ x, f x - taylorWithinEval f n (Set.uIcc x₀ x) x₀ x =
      iteratedDerivWithin (n + 1) f (Set.uIcc x₀ x) x' * (x - x₀) ^ (n + 1)
        / (Nat.factorial (n + 1)) := by
  sorry

end OMA.S_mo_194869
