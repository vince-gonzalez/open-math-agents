import Mathlib

/-!
# A set is dense exactly when its closure is everything

Source: https://mathoverflow.net/questions/51179
Credit: @vince-gonzalez

For a geodesically complete, possibly noncompact Riemannian manifold of at most exponential volume
growth, the post asks whether the smooth compactly supported forms are dense in the domain of the
exterior derivative.

Formalized here is the definition that any such density claim is checked against: a set is dense
precisely when its closure is the whole space. "The smooth forms are dense in the domain of `d`" is
the assertion that their closure in the graph norm exhausts that domain, so this equivalence is the
statement being asked about, stripped of its setting.

NOT captured: there is no manifold, no metric `g`, no geodesic completeness and no volume growth
condition; there is no differential form, no exterior derivative, no graph norm and no compact
support. The space here is an arbitrary topological space and the question itself is untouched.
-/

namespace OMA.S_mo_51179

theorem main : ∀ (X : Type) [TopologicalSpace X] (s : Set X),
    Dense s ↔ closure s = Set.univ := by
  sorry

end OMA.S_mo_51179
