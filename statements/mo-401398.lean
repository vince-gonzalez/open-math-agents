import Mathlib

/-!
# Chevalley–Warning over `ℚ`?

A weak form of the Chevalley–Warning theorem says that a homogeneous polynomial of degree `d` in
`n > d` variables over a finite field has a nontrivial zero. The question asks whether the same
holds over the rational field `ℚ`: does every homogeneous polynomial of degree `d` in `n > d`
variables over `ℚ` have a zero in `ℚⁿ \ {0}`? Formalized: the statement that it always does, for
every degree `d ≥ 1` (degree `0` would make it fail for the trivial reason that a nonzero constant
has no zeros), and `main` asks for its negation.

Source: https://mathoverflow.net/questions/401398
-/

namespace OMA.S_mo_401398

/-- The property asked about: every homogeneous form over `ℚ` of degree `d ≥ 1` in `n > d`
variables has a nontrivial rational zero. -/
def ChevalleyWarningOverQ : Prop :=
  ∀ (n d : ℕ) (f : MvPolynomial (Fin n) ℚ), 1 ≤ d → d < n → f.IsHomogeneous d →
    ∃ x : Fin n → ℚ, x ≠ 0 ∧ MvPolynomial.eval x f = 0

theorem main : ¬ ChevalleyWarningOverQ := by
  sorry

end OMA.S_mo_401398
