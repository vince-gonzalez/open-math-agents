import Mathlib

/-!
# Dirichlet convolution preserves multiplicativity

Source: https://mathoverflow.net/questions/246977
Credit: @vince-gonzalez

The post asks which bounded sequences `a(n)` make the series `Σ a(p^k) p^(-sk) log p` the
logarithmic derivative of a function meromorphic on the whole plane, with `F` built as a ratio of
products of automorphic L-functions.

Formalized here is the closure property that keeps such a construction inside the multiplicative
world: the Dirichlet convolution of two multiplicative arithmetic functions is multiplicative. The
coefficients of a product of Dirichlet series are the convolution of the coefficient sequences, so
the ratios and products of L-functions the post writes down have multiplicative coefficients
whenever their factors do.

NOT captured: logarithmic derivatives, meromorphic continuation, the pole structure
`±k/(s - β)`, automorphic L-functions, the Riemann hypothesis, and the description of the
admissible sequences the post asks for.
-/

namespace OMA.S_mo_246977

theorem main : ∀ (R : Type) [CommSemiring R] (f g : ArithmeticFunction R),
    f.IsMultiplicative → g.IsMultiplicative → (f * g).IsMultiplicative := by
  sorry

end OMA.S_mo_246977
