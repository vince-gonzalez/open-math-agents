import OMAStatements.S_mo_209697

/-!
# Conjunction split of `mo-209697`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_209697_R1

open Matrix
open scoped ComplexOrder
open OMA.S_mo_209697

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∀ (n : ℕ), 0 < n → ∀ B : Matrix (Fin n) (Fin n) ℝ,
    (∀ i j, |B i j| = (Real.sqrt (2*(n:ℝ)))⁻¹) → ∀ hp : (gram B).PosDef,
    ((2*(n:ℝ))^n)⁻¹ ≤ (gram B).det ∧
      ∀ i, ((2*(n:ℝ))^(3*n-1))⁻¹ ≤ hp.isHermitian.eigenvalues i)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (∀ ε : ℝ, 0 < ε → ∃ B : Matrix (Fin 2) (Fin 2) ℂ,
      (∀ i j, ‖B i j‖ = 1/2) ∧ ∃ hp : (gram B).PosDef,
        (gram B).det.re < ε ∧ ∃ i, hp.isHermitian.eigenvalues i < ε)

theorem main : H1 → H2 → type_of% @OMA.S_mo_209697.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_mo_209697_R1
