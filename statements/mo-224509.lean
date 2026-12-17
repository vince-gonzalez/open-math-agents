import Mathlib

/-!
# One-point compactification of a topological space

Source: https://mathoverflow.net/questions/224509
Credit: @vince-gonzalez

The post asks for an equivariant form of Nagata's compactification theorem: given a
finite group `G` acting on an algebraic variety `X` over `ℂ`, is there always a proper
variety `X̄` carrying a `G`-action for which `X → X̄` is a `G`-equivariant open dense
embedding? Nagata's own construction makes arbitrary choices, so the compactification it
produces need not respect the automorphisms of `X`.

Formalized here is the compactness that any such construction has to deliver in the first
place: for every topological space `X`, the one-point compactification `OnePoint X` is a
compact space. This is the existence half of a compactification, stripped of the group.

NOT captured: there is no group action, no equivariance, and no algebraic geometry at all
here. `OnePoint X` is a topological compactification, not a proper variety; properness in
the sense of schemes, the open dense embedding, separatedness, and the finite group `G`
are all absent. The post's actual question — whether the compactification can be chosen
`G`-equivariantly — is untouched.
-/

namespace OMA.S_mo_224509

theorem main : ∀ (X : Type) [TopologicalSpace X], CompactSpace (OnePoint X) := by
  sorry

end OMA.S_mo_224509
