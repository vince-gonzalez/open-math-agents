import Mathlib

/-!
# Almost-everywhere equality is transitive

Source: https://mathoverflow.net/questions/481780
Credit: @vince-gonzalez

On a filtered probability space, for an SDE driven by a real Brownian motion, the post asks
whether uniqueness of the weak solution already yields uniqueness of the strong solution — the
converse direction of the Yamada–Watanabe correspondence.

Formalized here is the relation in which all such uniqueness statements are phrased: equality
`μ`-almost everywhere is transitive. "The solution is unique" means any two solutions agree off a
null set, and chaining two such comparisons is what lets uniqueness be transported between the
weak and strong formulations at all.

NOT captured: there is no stochastic differential equation, no Brownian motion, no filtration and
no adapted process; there is no notion of weak or strong solution, no pathwise uniqueness, no
uniqueness in law, and no Yamada–Watanabe theorem. The functions here are real-valued maps on a
bare measurable space.
-/

namespace OMA.S_mo_481780

theorem main : ∀ (α : Type) [MeasurableSpace α] (μ : MeasureTheory.Measure α) (f g h : α → ℝ),
    f =ᵐ[μ] g → g =ᵐ[μ] h → f =ᵐ[μ] h := by
  sorry

end OMA.S_mo_481780
