import Mathlib

/-!
# The inverse of a homeomorphism is continuous

Source: https://mathoverflow.net/questions/96482
Credit: @vince-gonzalez

The post takes two compact smooth manifolds of dimension `n > 4` that are homeomorphic but not
diffeomorphic, with a finite group acting faithfully by diffeomorphisms on the first, and asks what
can be said about the induced action on the second.

Formalized here is the "homeomorphic" half of that hypothesis: a homeomorphism has continuous
inverse. Transporting a group action from one manifold to the other along the homeomorphism uses
the inverse map as well as the map itself, so continuity of the inverse is what makes the
transported action continuous at all.

NOT captured: there is no smooth structure, no dimension hypothesis, and no exotic pair — being
homeomorphic but not diffeomorphic is not expressible here, since nothing is a manifold. There is
no group, no faithful action and no diffeomorphism. Only continuity of the inverse is stated.
-/

namespace OMA.S_mo_96482

theorem main : ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (h : X ≃ₜ Y),
    Continuous h.symm := by
  sorry

end OMA.S_mo_96482
