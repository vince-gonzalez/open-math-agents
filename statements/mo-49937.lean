import Mathlib

/-!
# A multiplicative arithmetic function splits on coprime arguments

Source: https://mathoverflow.net/questions/49937
Credit: @vince-gonzalez

The post supposes an elliptic curve `E` over `ℚ` of conductor `N < k³` whose Fourier coefficients
behave in a prescribed way, and asks whether such "fake CM" curves exist.

Formalized here is the property those Fourier coefficients have: a multiplicative arithmetic
function satisfies `f(mn) = f(m)f(n)` whenever `m` and `n` are coprime. The coefficients `a_n` of
the `L`-function of an elliptic curve are multiplicative in exactly this sense, which is why a
hypothesis about them reduces to a hypothesis about `a_p` at primes — the form the post's question
takes.

NOT captured: there is no elliptic curve, no conductor, no modular form, no `L`-function and no
complex multiplication; the function here is an arbitrary multiplicative arithmetic function with
no connection to any curve. The post's existence question is not addressed.
-/

namespace OMA.S_mo_49937

theorem main : ∀ (f : ArithmeticFunction ℤ), f.IsMultiplicative →
    ∀ m n : ℕ, Nat.Coprime m n → f (m * n) = f m * f n := by
  sorry

end OMA.S_mo_49937
