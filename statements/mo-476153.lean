import Mathlib

/-!
# Compact operators form a two-sided ideal

Source: https://mathoverflow.net/questions/476153
Credit: @vince-gonzalez

The post asks whether a non-unital C*-subalgebra $A$ of $B(H)$ whose second dual is $B(H)$ must be
the ideal $K(H)$ of compact operators.

Formalized here is the structure of that candidate ideal, for operators on a normed space over the
complex numbers: the zero operator is compact, a sum of compact operators is compact, and composing
a compact operator with a continuous linear map on either side again gives a compact operator. Those
are exactly the closure properties that make $K(H)$ a two-sided ideal, which is what the question
presupposes about its answer.

NOT captured: the C*-algebra structure, the second dual and its identification with $B(H)$,
non-unitality, norm-closedness of the ideal, and the uniqueness claim the post is asking about.
-/

namespace OMA.S_mo_476153

theorem main : ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℂ E],
    IsCompactOperator (0 : E → E) ∧
      (∀ f g : E → E, IsCompactOperator f → IsCompactOperator g → IsCompactOperator (f + g)) ∧
      (∀ (f : E → E) (u : E →L[ℂ] E), IsCompactOperator f →
        IsCompactOperator (f ∘ u) ∧ IsCompactOperator (u ∘ f)) := by
  sorry

end OMA.S_mo_476153
