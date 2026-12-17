import Mathlib

/-!
# A sum of compact operators is compact

Source: https://mathoverflow.net/questions/455066
Credit: @vince-gonzalez

The post asks whether a group `G` of bounded operators on `ℓ²`, uniformly bounded in norm and
consisting entirely of operators of the form "identity + compact", must be similar to a group of
unitaries.

Formalized here is the closure property that makes "identity + compact" a sensible class to speak
of: the sum of two compact operators is compact. Products and differences of elements of the form
`1 + K` stay in that form precisely because the compacts are closed under addition, so `G` lands
inside the class at all.

NOT captured: there is no group, no uniform norm bound, no similarity transformation and no
unitary. The space is a general normed space rather than `ℓ²`, the operators are plain functions,
and nothing is of the form "identity + compact" — only additivity of compactness is stated. The
post's question is untouched.
-/

namespace OMA.S_mo_455066

theorem main : ∀ (E F : Type) [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] (f g : E → F),
    IsCompactOperator f → IsCompactOperator g → IsCompactOperator (f + g) := by
  sorry

end OMA.S_mo_455066
