import Mathlib

/-!
The question recalls the standard bases of the ring `𝒮_n` of symmetric polynomials in `n`
variables (monomial symmetric functions, power sums, Schur functions) before asking for a
representation-theoretic meaning of Jack polynomials. Underlying all these bases is the fundamental
theorem of symmetric polynomials: `𝒮_n` is a polynomial ring on the elementary symmetric polynomials.
This file states that over `ℚ`: the map sending the `i`-th variable to `e_{i+1}` is an algebra
isomorphism from `ℚ[X_0, …, X_{n-1}]` onto the symmetric subalgebra.

Not stated here: the monomial, power-sum or Schur bases, Jack polynomials, or any representation-theoretic
interpretation.

Source: https://mathoverflow.net/questions/36816
-/

namespace OMA.S_mo_36816

theorem main :
    ∀ n : ℕ, Function.Bijective (MvPolynomial.esymmAlgHom (Fin n) ℚ n) := by
  sorry

end OMA.S_mo_36816
