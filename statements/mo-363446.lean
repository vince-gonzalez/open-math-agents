import Mathlib

/-!
# A subgroup is closed under division

Source: https://mathoverflow.net/questions/363446
Credit: @vince-gonzalez

Hamilton's Nash–Moser paper introduces tame Fréchet Lie groups, and the post asks whether the
symplectomorphism group of a compact symplectic manifold is a tame Fréchet Lie subgroup of
`Diff(X)`.

Formalized here is the algebraic half of "subgroup", without which the analytic half has nothing
to attach to: a subgroup is closed under division, `a, b ∈ H → a / b ∈ H`. The symplectomorphisms
form a subgroup of the diffeomorphisms in exactly this sense, and the open question is only
whether that subgroup is tame.

NOT captured: there is no manifold, no symplectic form, no diffeomorphism or symplectomorphism
group, and no Fréchet space, tame structure, or Nash–Moser inverse function theorem. Nothing here
is infinite-dimensional or topological at all, so the post's question — tameness — is entirely
absent.
-/

namespace OMA.S_mo_363446

theorem main : ∀ (G : Type) [Group G] (H : Subgroup G) (a b : G),
    a ∈ H → b ∈ H → a / b ∈ H := by
  sorry

end OMA.S_mo_363446
