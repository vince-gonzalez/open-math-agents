import Mathlib

/-!
# An irrational number equals no rational number

Source: https://mathoverflow.net/questions/515519
Credit: @vince-gonzalez

The post discusses a recent proof of the irrationality of `ζ(5)` which uses Hankel determinants, and
asks about the mechanism behind it.

Formalized here is what the conclusion of such a proof asserts: an irrational real number is
different from every rational number. A Hankel-determinant argument produces rational
approximations too good for any rational to admit, and what it thereby establishes is exactly this
separation from all of `ℚ`.

NOT captured: `ζ(5)` does not appear, nor does the zeta function, any Hankel determinant, any
continued fraction or any approximation estimate. Nothing here shows that a particular number is
irrational — irrationality is a hypothesis, not a conclusion — so the proof the post asks about is
in no way reconstructed.
-/

namespace OMA.S_mo_515519

theorem main : ∀ (x : ℝ), Irrational x → ∀ q : ℚ, x ≠ (q : ℝ) := by
  sorry

end OMA.S_mo_515519
