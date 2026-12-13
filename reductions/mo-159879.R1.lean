import OMAStatements.S_mo_159879

/-!
# Conjunction split of `mo-159879`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_159879_R1

open Matrix
open OMA.S_mo_159879

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (¬ ∀ (n : ℕ) (B : Matrix (Fin n) (Fin n) ℝ), B.PosSemidef →
      ∀ S : Finset (Fin n), coefficient B S ≠ 0)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (¬ ∀ (n : ℕ) (B : Matrix (Fin n) (Fin n) ℝ), B.PosSemidef →
      ∀ S : Finset (Fin n), 0 ≤ coefficient B S)

theorem main : H1 → H2 → type_of% @OMA.S_mo_159879.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_mo_159879_R1
