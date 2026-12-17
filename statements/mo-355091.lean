import Mathlib

/-!
# The absolute norm of ideals is multiplicative

Source: https://mathoverflow.net/questions/355091
Credit: @vince-gonzalez

For a number field `K` with ring of integers `𝒪_K`, the post asks for an explicit form of the
Landau prime ideal theorem: a bound, with explicit constants, on the number of prime ideals
`𝔭` with `N(𝔭) ≤ x`.

Formalized here is the property of the norm that makes such a count a count of something
arithmetic: `Ideal.absNorm` is multiplicative, `N(IJ) = N(I) N(J)`. Because the norm turns
ideal multiplication into ordinary multiplication, counting ideals by norm is the ideal-theoretic
analogue of counting integers by size, which is what the prime ideal theorem exploits.

NOT captured: there is no counting function, no `x`, no asymptotic and no explicit constant or
error term. Primes do not appear — the statement is about arbitrary ideals — and nothing here is
analytic: no Dedekind zeta function, no zero-free region. The post's request for an explicit
Landau bound is not addressed.
-/

namespace OMA.S_mo_355091

theorem main : ∀ (K : Type) [Field K] [NumberField K] (I J : Ideal (NumberField.RingOfIntegers K)),
    Ideal.absNorm (I * J) = Ideal.absNorm I * Ideal.absNorm J := by
  sorry

end OMA.S_mo_355091
