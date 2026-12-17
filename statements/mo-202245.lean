import Mathlib

/-!
# Connected components are points in a totally disconnected space

Source: https://mathoverflow.net/questions/202245
Credit: @vince-gonzalez

The post defines the `V`-kernel of a finite inverse monoid as an intersection of preimages of the
identity under relational morphisms into groups of a pseudovariety, and asks when the inclusion
`K_V(K_W(M)) ⊆ K_(V*W)(M)` reverses.

Formalized here is the separation property of the profinite topology those kernels are computed in:
in a totally disconnected space the connected component of a point is just that point. This is what
makes a profinite closure the intersection of the clopen sets containing a subset, which is the form
in which kernels like `K_V(M)` are defined.

NOT captured: pseudovarieties of finite groups, finite inverse monoids, relational morphisms,
kernels, the semidirect product `V * W`, and the question of when the inclusion reverses.
-/

namespace OMA.S_mo_202245

theorem main : ∀ (X : Type) [TopologicalSpace X] [TotallyDisconnectedSpace X] (x : X),
    connectedComponent x = {x} := by
  sorry

end OMA.S_mo_202245
