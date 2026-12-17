import Mathlib

/-!
# Euler's relation bounds the topological form parameter below one

Source: https://mathoverflow.net/questions/26346
Credit: @vince-gonzalez

The post considers all topologically inequivalent polyhedral graphs with `k` edges, counted by
OEIS A002840, defines the form parameter `β := v / (k + 2)` where `v` is the number of
vertices, and asks for the limiting distribution of `β` as `k` grows.

Formalized here is why `β` is a normalized parameter at all. Euler's relation for a polyhedral
graph gives `v + f = k + 2`, so the denominator is exactly `v + f`; granted that relation and
at least one face, `β < 1`. The parameter therefore lands in the unit interval by
construction, which is what makes a limiting distribution on it meaningful.

NOT captured: Euler's relation is a hypothesis here, not a theorem — there is no polyhedral
graph, no planarity, no embedding and no proof of `v - e + f = 2`. A002840 does not appear, no
counting is done, and there is no distribution, no limit as `k → ∞`, and no lower bound on
`β`. The post's question is untouched.
-/

namespace OMA.S_mo_26346

theorem main : ∀ v f k : ℕ, v + f = k + 2 → 0 < f → (v : ℝ) / (k + 2) < 1 := by
  sorry

end OMA.S_mo_26346
