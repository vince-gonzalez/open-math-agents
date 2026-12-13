import OMAStatements.S_mo_19726

/-!
# Conjunction split of `mo-19726`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_19726_R1

open OMA.S_mo_19726

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∀ (R M : Type) [Ring R] [AddCommGroup M] [Module R M],
      HomComparisonInjective R M ↔ Module.Finite R M)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (∀ (R : Type) [CommRing R],
      (∀ I : Ideal R, HomComparisonInjective R I) ↔ IsNoetherianRing R)

theorem main : H1 → H2 → type_of% @OMA.S_mo_19726.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_mo_19726_R1
