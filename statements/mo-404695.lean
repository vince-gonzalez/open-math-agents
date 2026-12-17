import Mathlib

/-!
# An indicator function agrees with its argument on the set

Source: https://mathoverflow.net/questions/404695
Credit: @vince-gonzalez

The post recalls the Bedford–Taylor identity for bounded plurisubharmonic `u`, `v` on a domain in
`ℂⁿ`, `1_{u>v}(dd^c u)^n = 1_{u>v}(dd^c max(u,v))^n`, and asks about extending Monge–Ampère
masses.

Formalized here is the mechanism that makes both sides comparable: on the set being cut out, the
indicator leaves the measure untouched, `Set.indicator s f x = f x` for `x ∈ s`. The identity is
an assertion that two Monge–Ampère measures agree on `{u > v}`, and the indicator is how that
restriction is expressed.

NOT captured: there is no plurisubharmonic function, no `dd^c` operator, no Monge–Ampère measure
and no `max(u, v)`. Nothing is complex, nothing is a domain in `ℂⁿ`, and the Bedford–Taylor
theorem itself is not formalized, nor is any extension of masses. Only the indicator's defining
property is stated.
-/

namespace OMA.S_mo_404695

theorem main : ∀ (α : Type) (s : Set α) (f : α → ℝ) (x : α), x ∈ s →
    Set.indicator s f x = f x := by
  sorry

end OMA.S_mo_404695
