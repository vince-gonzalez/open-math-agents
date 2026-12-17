import Mathlib

/-!
# Evaluating a composite polynomial

Source: https://mathoverflow.net/questions/74069
Credit: @vince-gonzalez

The post models part of a physical simulation as a directed graph whose nodes are polynomials, and
computes the graph by functional composition along its edges.

Formalized here is the rule that makes such a computation well defined: evaluating a composite
polynomial at a point is the same as evaluating the outer polynomial at the value of the inner one,
`(p.comp q).eval x = p.eval (q.eval x)`. Composing along an edge and then evaluating agrees with
evaluating node by node, which is what lets the graph be collapsed to a single polynomial.

NOT captured: there is no graph, no node, no edge and no directed structure; nothing about the
physical simulation is represented, and there is no claim about the size, degree or complexity of
the composite the post is actually concerned with. This is the two-polynomial case only.
-/

namespace OMA.S_mo_74069

theorem main : ∀ (p q : Polynomial ℝ) (x : ℝ),
    (p.comp q).eval x = p.eval (q.eval x) := by
  sorry

end OMA.S_mo_74069
