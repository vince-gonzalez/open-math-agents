import Mathlib

/-!
# A non-zero integer polynomial has finitely many roots

Source: https://mathoverflow.net/questions/406231
Credit: @vince-gonzalez

The post asks whether Hilbert's tenth problem is decidable for two-variable equations, noting that
the general case is undecidable but the genus two case is open.

Formalized here is the one-variable fact that bounds the search in any such decision procedure: a
non-zero polynomial over the integers has only finitely many integer roots. The difficulty in the
post is precisely that the two-variable case admits no such finiteness bound.

NOT captured: two-variable equations, genus, the decision problem itself, and the status of
Hilbert's tenth problem for curves, which the post is asking about.
-/

namespace OMA.S_mo_406231

theorem main : ∀ (p : Polynomial ℤ), p ≠ 0 → {x : ℤ | p.IsRoot x}.Finite := by
  sorry

end OMA.S_mo_406231
