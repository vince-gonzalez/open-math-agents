import Mathlib

/-!
# Polynomials are dense in the continuous functions on a closed interval

Source: https://mathoverflow.net/questions/181816
Credit: @vince-gonzalez

The post asks under what conditions the union of the spaces `A(V_i)`, of `W^{1,2}` functions
supported in an increasing exhaustion `V_i` of a domain `Ω`, is dense in `A(Ω)`.

Formalized here is the archetype of a density statement of this shape, Weierstrass's theorem: the
polynomial functions on a closed interval have topological closure the whole algebra of continuous
functions on it. It is the model the post's question is patterned on, a subalgebra given by simple
generators being dense in the space it sits inside.

NOT captured: Sobolev spaces `W^{1,2}` and compact support, the exhaustion `V_i` and equality up to
measure zero, domains in `ℝⁿ` and compact manifolds, and the conditions for density the post asks
for. The statement proved here is about continuous functions on an interval, not about `A(Ω)`.
-/

namespace OMA.S_mo_181816

theorem main : ∀ a b : ℝ,
    (polynomialFunctions (Set.Icc a b)).topologicalClosure = ⊤ := by
  sorry

end OMA.S_mo_181816
