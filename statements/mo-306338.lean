import Mathlib

/-!
# Equality is transitive

Source: https://mathoverflow.net/questions/306338
Credit: @vince-gonzalez

Having followed homotopy type theory since 2013, the post asks what cubical type theory adds — what
the point of it is relative to the earlier development.

Formalized here is the operation that cubical type theory gives computational content to:
transitivity of equality. In homotopy type theory an element of an identity type is a path, and
composing two paths is this transitivity; the difficulty cubical type theory addresses is that
composition and the univalence axiom must actually compute, rather than merely exist.

NOT captured: there is no type theory under discussion here — Lean's `Eq` is a proof-irrelevant
propositional equality, not a path type, so there is no higher structure, no univalence, no
Kan filling and nothing cubical whatsoever. The post's question about what cubical type theory
achieves is not addressed, and could not be by a statement inside the ambient logic.
-/

namespace OMA.S_mo_306338

theorem main : ∀ (α : Type) (a b c : α), a = b → b = c → a = c := by
  sorry

end OMA.S_mo_306338
