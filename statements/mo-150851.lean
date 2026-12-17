import Mathlib

/-!
# Associativity of Markov kernel composition

Source: https://mathoverflow.net/questions/150851
Credit: @vince-gonzalez

The post takes a diffusion `X` on `[0, T]` with generator `A^X g = f g' + (σ²/2) g''`, where
`σ² ≥ ε > 0`, forms the additive functional `τ_t(ω) = inf {s ≥ 0 : ∫₀ˢ σ²(ω_r) dr > t}`, and
defines the time-changed process `Y_t := X_{τ_t(X)}`. It asks what can be said about `Y` when
the underlying process is not time-homogeneous.

Formalized here is the law that makes any such time change composable: composition of Markov
kernels is associative, `(ξ ∘ η) ∘ κ = ξ ∘ (η ∘ κ)`. A time change reindexes a process by
composing its transition kernels along the new clock, and that reindexing is only coherent
because the order of composition does not matter.

NOT captured: there is no diffusion, no generator, no drift `f` or volatility `σ`, and no
functional `τ`. Nothing here is about non-homogeneity — kernels carry no time parameter in
this statement — and the Chacon–Jamison style result the post builds on does not appear. Only
the associativity underneath is formalized.
-/

namespace OMA.S_mo_150851

theorem main : ∀ (α β γ δ : Type) [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    [MeasurableSpace δ] (ξ : ProbabilityTheory.Kernel γ δ) (η : ProbabilityTheory.Kernel β γ)
    (κ : ProbabilityTheory.Kernel α β),
    ProbabilityTheory.Kernel.comp (ProbabilityTheory.Kernel.comp ξ η) κ
      = ProbabilityTheory.Kernel.comp ξ (ProbabilityTheory.Kernel.comp η κ) := by
  sorry

end OMA.S_mo_150851
