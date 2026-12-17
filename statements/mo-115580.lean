import Mathlib

/-!
# Monotonicity of the prime counting function

Source: https://mathoverflow.net/questions/115580
Credit: @vince-gonzalez

The post studies the behaviour as $x \to \infty$ of $F(x) = \sum_{1 < n \le x} (-1)^{\pi(n)}$, where
$\pi$ is the prime counting function, and asks for estimates on its growth.

Formalized here is the basic property of the counting function that the alternating sum is built
from: $\pi$ is monotone, as is the shifted variant counting primes below $n$. Monotonicity is what
makes the sign $(-1)^{\pi(n)}$ change only at primes, which is the mechanism driving the sum.

NOT captured: the alternating sum itself, its oscillation, and the asymptotic estimates the post is
asking for.
-/

namespace OMA.S_mo_115580

theorem main : Monotone Nat.primeCounting ∧ Monotone Nat.primeCounting' := by
  sorry

end OMA.S_mo_115580
