import Mathlib

/-!
# The value of the red-and-black card game

Source: https://math.stackexchange.com/questions/1463216
Credit: @vince-gonzalez

A deck of $r_0$ red and $b_0$ black cards is shuffled. The host turns the cards up one at a time; a
red card pays the player \$1 and a black card costs the player \$1, debt is allowed, and the player
may stop at any time, including before the first card. Writing $\Delta = r_0 - b_0$, the post records
that at a state with $r$ red and $b$ black cards still face down the accumulated balance is
$(b - r) + \Delta$, and that the value of the game satisfies the recurrence
$$f_\Delta(r,b) = \max\left(b - r + \Delta,\ \frac{r}{r+b} f_\Delta(r-1,b)
  + \frac{b}{r+b} f_\Delta(r,b-1)\right),$$
the two arguments of the maximum being "stop now" and "turn one more card". It then asks for the
asymptotic behaviour of $f(n,n)$, and more generally of $f(n+\Delta,n)$.

Formalized here: that recurrence, as the definition `value`, and the fact that the value of the game
is never below what the player takes by stopping where they stand. The recurrence is quoted verbatim
from the post; `value` is defined by it, recursing on `r + b`, with the player free to stop in every
state.

What this does NOT capture: the question actually asked. The asymptotics of $f(n,n)$ and of
$f(n+\Delta,n)$ are not formalized here and nothing below bears on them; neither is the optimal
stopping rule, nor any closed form for the value.
-/

namespace OMA.S_mse_1463216

/-- The value of the game with `r` red and `b` black cards face down, when the deck started with
`Δ` more red cards than black. In each state the player may stop, taking the balance
`b - r + Δ`, or turn one more card, which is red with probability `r / (r + b)`. -/
def value (D : ℤ) : ℕ → ℕ → ℚ
  | 0, 0 => (D : ℚ)
  | 0, b + 1 => max ((b + 1 : ℚ) - (0 : ℚ) + (D : ℚ)) (value D 0 b)
  | r + 1, 0 => max ((0 : ℚ) - (r + 1 : ℚ) + (D : ℚ)) (value D r 0)
  | r + 1, b + 1 =>
      max ((b + 1 : ℚ) - (r + 1 : ℚ) + (D : ℚ))
        (((r + 1 : ℚ) / (r + b + 2 : ℚ)) * value D r (b + 1)
          + ((b + 1 : ℚ) / (r + b + 2 : ℚ)) * value D (r + 1) b)
  termination_by r b => r + b

/-- The value of the game is never below the balance the player would take by stopping at once. -/
theorem main : ∀ (D : ℤ) (r b : ℕ), ((b : ℚ) - (r : ℚ) + (D : ℚ)) ≤ value D r b := by
  sorry

end OMA.S_mse_1463216
