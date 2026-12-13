import OMAStatements.S_mo_206970

/-!
# Conjunction split of `mo-206970`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_206970_R1

open OMA.S_mo_206970

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∀ f g : ℝ → ℝ → ℝ, NonnegIncr f → NonnegIncr g → Supermod f → Supermod g →
      Supermod (fun x y => f x y * g x y))

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (∀ f g : ℝ → ℝ → ℝ, NonnegIncr f → NonnegIncr g → StrictSupermod f → StrictSupermod g →
      StrictSupermod (fun x y => f x y * g x y))

theorem main : H1 → H2 → type_of% @OMA.S_mo_206970.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_mo_206970_R1
