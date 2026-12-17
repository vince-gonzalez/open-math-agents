import Mathlib

/-!
# Translation preserves continuity

Source: https://mathoverflow.net/questions/405499
Credit: @vince-gonzalez

With `H ∈ (1/2, 1)` and `Ω = C₀([0,T], ℝᵈ)` carrying fractional Wiener measure `P^H`, the post
asks about continuity of the translation operator in fractional white noise analysis — how
shifting a path acts on the space.

Formalized here is the elementary fact underneath: composing a continuous function with a shift
leaves it continuous. Translation acts on path space by precomposition, so continuity of the
shifted object is inherited from the unshifted one before any measure is involved.

NOT captured: there is no Hurst parameter, no fractional Brownian motion, no Wiener measure and
no path space — the domain here is `ℝ`, not `C₀([0,T], ℝᵈ)`. Nothing addresses quasi-invariance of
`P^H` under translation, the Cameron–Martin space, or continuity of the induced operator on
`Lᵖ(P^H)`, which is what the post is really asking.
-/

namespace OMA.S_mo_405499

theorem main : ∀ (f : ℝ → ℝ), Continuous f → ∀ h : ℝ, Continuous (fun x => f (x + h)) := by
  sorry

end OMA.S_mo_405499
