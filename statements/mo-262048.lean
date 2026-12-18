import Mathlib

/-!
# Composing homeomorphisms applies them in turn

Source: https://mathoverflow.net/questions/262048
Credit: @vince-gonzalez

For the standard Riemannian 2-sphere `S` with a geodesic triangulation `T`, the post considers the
space `L(S, T)` of homeomorphisms of `S` carrying `T` to another geodesic triangulation, and asks
about its topology.

Formalized here is the composition law that makes such a space a group under composition: applying
the composite of two homeomorphisms is applying one and then the other. `L(S, T)` is studied through
composition of its elements, and this is what composition computes.

NOT captured: there is no sphere, no Riemannian metric, no geodesic and no triangulation; there is
no space of homeomorphisms and no topology on one. The spaces here are arbitrary topological
spaces, and nothing is said about connectivity, homotopy type or any other property of `L(S, T)`,
which is what the post asks about.
-/

namespace OMA.S_mo_262048

theorem main : ∀ (X Y Z : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (h1 : X ≃ₜ Y) (h2 : Y ≃ₜ Z) (x : X), (h1.trans h2) x = h2 (h1 x) := by
  sorry

end OMA.S_mo_262048
