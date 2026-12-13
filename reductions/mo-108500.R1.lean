import OMAStatements.S_mo_108500

/-!
# Conjunction split of `mo-108500`

The target `main` is a conjunction of 4 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_108500_R1

open Matrix Finset Set
open OMA.S_mo_108500

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∀ n : ℕ, convexHull ℝ (balanced n) = quarticHull n)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (∀ n : ℕ, convexHull ℝ (balanced n) ⊆ relaxed n)

/-- The third conjunct of `main`. -/
def H3 : Prop :=
  examplePair ∈ (relaxed 3).extremePoints ℝ

/-- The fourth conjunct of `main`. -/
def H4 : Prop :=
  examplePair ∉ convexHull ℝ (balanced 3)

theorem main : H1 → H2 → H3 → H4 → type_of% @OMA.S_mo_108500.main := by
  intro h1 h2 h3 h4
  exact ⟨h1, h2, h3, h4⟩

end OMA.R_mo_108500_R1
