import Mathlib

/-!
# The Frobenius identity in characteristic `p`

Source: https://mathoverflow.net/questions/235186
Credit: @vince-gonzalez

The Dieudonné module `M(X)` of a `p`-divisible group over a perfect field `k` of characteristic `p`
is often thought of as a cohomology group, and the post asks in what sense that is literally true.

Formalized here is the identity that the Frobenius on such a module comes from: in characteristic
`p`, `(x + y)^p = x^p + y^p`. A Dieudonné module is a module with semilinear operators `F` and `V`,
and `F` is semilinear precisely over the Frobenius, whose additivity is this freshman's-dream
identity.

NOT captured: there is no `p`-divisible group, no Dieudonné module, no Witt vectors, no crystalline
or de Rham cohomology and no comparison between them; the operators `F` and `V` do not appear. Only
the additivity of the `p`-th power map in a commutative ring of characteristic `p` is stated.
-/

namespace OMA.S_mo_235186

theorem main : ∀ (k : Type) [CommRing k] (p : ℕ) [Fact p.Prime] [CharP k p] (x y : k),
    (x + y) ^ p = x ^ p + y ^ p := by
  sorry

end OMA.S_mo_235186
