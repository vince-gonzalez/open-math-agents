import Mathlib

/-!
# A counting function is monotone

Source: https://mathoverflow.net/questions/416904
Credit: @vince-gonzalez

For a compact Riemannian manifold `M`, Weyl's law gives the asymptotics of the eigenvalue
counting function `N(T) = #{|λ| ≤ T}` as `T → ∞`. The post asks what happens along a tower of
covers, where the manifold varies as well as `T`.

Formalized here is the property of `N` that makes it a counting function at all: it is monotone,
`s ⊆ t → s.card ≤ t.card`. Since the eigenvalues counted at `T` are a subset of those counted at
any larger `T`, `N` is nondecreasing, which is what lets an asymptotic be stated for it.

NOT captured: there is no manifold, no metric, no Laplacian and no eigenvalue — the sets here are
finite sets of naturals. There is no asymptotic, no Weyl constant, no volume term, and nothing
about covers or towers, so the post's question about uniformity along a tower is untouched.
-/

namespace OMA.S_mo_416904

theorem main : ∀ (s t : Finset ℕ), s ⊆ t → s.card ≤ t.card := by
  sorry

end OMA.S_mo_416904
