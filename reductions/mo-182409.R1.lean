import OMAStatements.S_mo_182409

/-!
# Conjunction split of `mo-182409`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_mo_182409_R1

open MeasureTheory
open OMA.S_mo_182409

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ᵐ x ∂μ, x ∈ Set.Icc (0:ℝ) 1) ∧
      (∀ z : ℂ, Integrable (fun x : ℝ => Complex.exp (z * x)) μ) ∧
      Differentiable ℂ (transform μ) ∧ (∀ z : ℂ, ‖transform μ z‖ ≤ Real.exp |z.re|) ∧
      (∀ q : ℚ, ∃ z : ℂ, z.re=q ∧ transform μ z=0) ∧
      ∀ a b : ℝ, a<b → ∃ z : ℂ, a<z.re ∧ z.re<b ∧ transform μ z=0)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (∀ (μ : Measure ℝ) [IsProbabilityMeasure μ], (∀ᵐ x ∂μ, |x|≤1) →
      ∀ R : ℝ, 0≤R → Real.exp R * (1-μ.real {0}) < μ.real {0} →
        ∀ z : ℂ, |z.re|≤R → transform μ z ≠ 0)

theorem main : H1 → H2 → type_of% @OMA.S_mo_182409.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_mo_182409_R1
