import Mathlib

/-!
# Closed form of the sum of binomial coefficients C(2z, z - k n)

The question (https://mathoverflow.net/questions/291946) asks for a simpler form of
`∑_{k ≥ 1} C(2z, z - k n)` and, in particular, a closed form when `z` is an integer.

This statement gives the evaluation for every modulus `n ≥ 1`. The terms with `k n > z` vanish, so
the sum is finite and runs over `1 ≤ k ≤ z / n`. Writing `ζ` for any primitive `n`-th root of unity
in `ℂ`, the answer is the root-of-unity filter

    ∑_{k = 1}^{⌊z/n⌋} C(2z, z - k n)
      = (1 / (2n)) * ∑_{t < n} ζ^{-t z} (1 + ζ^t)^{2z}  -  C(2z, z) / 2,

which is the standard evaluation: the filter selects the indices congruent to `z` modulo `n`, and
the factor of two comes from folding the upper half of the row onto the lower half by
`C(2z, j) = C(2z, 2z - j)`, the middle term `C(2z, z)` being the one left over.

Taking `n = 1` and `ζ = 1` recovers `(4 ^ z - C(2z, z)) / 2`.

Source: https://mathoverflow.net/questions/291946

History: the first formalization of this problem covered only the case `n = 1`
(AI-generated with Claude Code, model claude-sonnet-5-5, submitted by @Genbox); it was flagged in
`content/open_review.json` on 2026-11-30 as a finite instance of the question. This statement
restates the question for general `n`. The `n = 1` case is a consequence, so nothing the earlier
statement asserted is lost.

Restated by @vince-gonzalez.
-/

namespace OMA.S_mo_291946

/-- For every modulus `n ≥ 1` and every primitive `n`-th root of unity `ζ` in `ℂ`, the sum
`∑_{k ≥ 1} C(2z, z - k n)` equals `(1/(2n)) ∑_{t < n} ζ^{-tz} (1 + ζ^t)^{2z} - C(2z, z)/2`. -/
theorem main : ∀ (n z : ℕ) (ζ : ℂ), 0 < n → IsPrimitiveRoot ζ n →
    (∑ k ∈ Finset.Icc 1 (z / n), ((2 * z).choose (z - k * n) : ℂ))
      = (∑ t ∈ Finset.range n, (ζ ^ t)⁻¹ ^ z * (1 + ζ ^ t) ^ (2 * z)) / (2 * n)
        - ((2 * z).choose z : ℂ) / 2 := by sorry

end OMA.S_mo_291946
