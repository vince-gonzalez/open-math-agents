import Mathlib

/-!
# The truncation domains of a maximal Hilbert transform are nested

Source: https://mathoverflow.net/questions/198471
Credit: @vince-gonzalez

The maximal Hilbert transform is defined by taking, at each point `x`, the supremum over
`ε > 0` of the truncated principal values `|∫_{|x-t| ≥ ε} f(t)/(x-t) dt|`, and it is known to
be bounded on `Lᵖ(ℝ)` for `1 < p < ∞`. The post asks what survives in the multivariate
setting, where only some directions are truncated.

Formalized here is the structure that makes this supremum a maximal operator in the first
place: the truncation domains are nested, `ε₁ ≤ ε₂` giving
`{t | ε₂ ≤ |x - t|} ⊆ {t | ε₁ ≤ |x - t|}`. The family of truncations is therefore monotone in
`ε`, which is what lets the supremum be approached by shrinking the excised ball.

NOT captured: there is no integral here, no Hilbert kernel `1/(x-t)`, no principal value, no
supremum, and no `Lᵖ` bound. Nothing is multivariate — this is one real variable, and the
question of which directions may be truncated is untouched. Only the nesting of the domains
is formalized.
-/

namespace OMA.S_mo_198471

theorem main : ∀ (x ε₁ ε₂ : ℝ), ε₁ ≤ ε₂ →
    {t : ℝ | ε₂ ≤ |x - t|} ⊆ {t : ℝ | ε₁ ≤ |x - t|} := by
  sorry

end OMA.S_mo_198471
