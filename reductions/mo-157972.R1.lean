import OMAStatements.S_mo_157972

/-!
# Conjunction split of `mo-157972`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_157972_R1

open MeasureTheory
open OMA.S_mo_157972

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∀ (n : ℕ) (f g : MvPolynomial (Fin n) ℝ),
    ConvexOn ℝ Set.univ (fun x => MvPolynomial.eval x f) →
    ConvexOn ℝ Set.univ (fun x => MvPolynomial.eval x g) →
    (∀ x, MvPolynomial.eval x f < MvPolynomial.eval x g) →
    ∃ h : MvPolynomial (Fin n) ℝ,
      ConvexOn ℝ Set.univ (fun x => MvPolynomial.eval x h) ∧
      ∀ x, MvPolynomial.eval x f < MvPolynomial.eval x h ∧
        MvPolynomial.eval x h < MvPolynomial.eval x g)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  ¬ (∀ (n d : ℕ) (f : MvPolynomial (Fin n) ℝ), f.totalDegree = 2 * d →
    ∃ g : MvPolynomial (Fin n) ℝ,
      ConvexOn ℝ Set.univ (fun x => MvPolynomial.eval x g) ∧
      (∀ x, MvPolynomial.eval x f < MvPolynomial.eval x g) ∧
      (∀ h : MvPolynomial (Fin n) ℝ, h ≠ g →
        ConvexOn ℝ Set.univ (fun x => MvPolynomial.eval x h) →
        (∀ x, MvPolynomial.eval x f < MvPolynomial.eval x h) →
        0 < ∫ x : Fin n → ℝ, MvPolynomial.eval x h - MvPolynomial.eval x g))

theorem main : H1 → H2 → type_of% @OMA.S_mo_157972.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_mo_157972_R1
