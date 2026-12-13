import OMAStatements.S_mo_167884

/-!
# Conjunction split of `mo-167884`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_167884_R1

open Matrix Finset
open scoped Matrix.Norms.Operator
open OMA.S_mo_167884

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∀ M : ℝ, ∃ (A : Mat 3) (b : Fin 3 → ℝ), Admissible A b ∧
      (∃ i, b i=1) ∧ ‖A‖=2 ∧ M < ‖A⁻¹‖)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (∀ n : ℕ, ∀ (A : Mat n) (b : Fin n → ℝ), Admissible A b →
      (∃ k : ℕ, ‖((1-A)^k)‖ < 1) ∧ ∀ k : ℕ,
      ‖((1-A)^k)‖ < 1 → ‖A⁻¹‖ ≤ k/(1-‖((1-A)^k)‖))

theorem main : H1 → H2 → type_of% @OMA.S_mo_167884.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_mo_167884_R1
