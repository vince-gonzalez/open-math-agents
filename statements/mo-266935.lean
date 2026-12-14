import Mathlib

/-!
The question discusses the Bender-Brody-Müller PT-symmetric Hamiltonian proposed as an approach to
the Hilbert-Pólya conjecture and the Riemann Hypothesis. The unconditional fact underlying the
prime number theorem, and the edge of the critical strip that the Riemann Hypothesis concerns, is
that `ζ(s)` has no zeros with `Re s ≥ 1`. This file states that.

Not stated here: the Riemann Hypothesis, the Hilbert-Pólya conjecture, or any claim about the
proposed Hamiltonian.

Source: https://mathoverflow.net/questions/266935
-/

namespace OMA.S_mo_266935

theorem main : ∀ s : ℂ, 1 ≤ s.re → riemannZeta s ≠ 0 := by
  sorry

end OMA.S_mo_266935
