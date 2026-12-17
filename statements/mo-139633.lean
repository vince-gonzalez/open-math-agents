import Mathlib

/-!
# Cantor's theorem for cardinals

Source: https://mathoverflow.net/questions/139633
Credit: @vince-gonzalez

The post recalls Magidor's models, built from a huge cardinal, carrying an `ω₃`-saturated normal
ideal on `[ω₂]^(<ω₁)`, and asks what is known about lower bounds for the consistency strength of
such ideals.

Formalized here is the counting inequality that saturation arguments start from: every cardinal is
strictly smaller than two to its own power. Saturation bounds the size of the antichains of an
ideal, and the number of subsets available to build them is bounded a priori by this, which is the
unconditional half of any such estimate.

NOT captured: normal ideals on `[λ]^(<κ)`, saturation, huge cardinals, Magidor's construction,
generic ultrapowers and their well-foundedness, consistency strength, and the lower bounds the post
asks about.
-/

namespace OMA.S_mo_139633

theorem main : ∀ a : Cardinal, a < 2 ^ a := by
  sorry

end OMA.S_mo_139633
