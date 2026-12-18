import Mathlib

/-!
# A composition of monotone maps is monotone

Source: https://mathoverflow.net/questions/385603
Credit: @vince-gonzalez

The post suggests that running the spectral sequence of a filtered complex `⋯ → F_n → F_{n+1} → ⋯`
can be viewed as doing deformation theory, and asks how far that view goes.

Formalized here is the order-theoretic shape of the filtration that drives such a spectral sequence:
a composition of monotone maps is monotone. A filtration is an increasing family, and passing from
one page of the spectral sequence to the next composes the filtration's inclusions — the result
staying increasing is what keeps the pages well defined.

NOT captured: there is no complex, no filtration of a complex, no spectral sequence, no page and no
differential; there is no deformation, no Maurer–Cartan equation and no deformation functor. The
maps here are monotone functions `ℕ → ℕ`, and the analogy the post proposes is not examined.
-/

namespace OMA.S_mo_385603

theorem main : ∀ (f g : ℕ → ℕ), Monotone f → Monotone g → Monotone (g ∘ f) := by
  sorry

end OMA.S_mo_385603
