import Mathlib

/-!
# A function of bounded variation is differentiable almost everywhere

Source: https://mathoverflow.net/questions/232456
Credit: @vince-gonzalez

The post takes `u` in `BV(Ω)` with jump set `S_u` of finite `(N-1)`-dimensional Hausdorff measure
and a sequence `u_δ` converging weakly with jump sets converging in Hausdorff distance, and asks
whether `u` can be modified to match those jump sets.

Formalized here is the regularity that bounded variation already gives, in one variable: a function
of locally bounded variation on the line is differentiable at almost every point. The jump set is
part of the set where differentiability fails, so this is the statement that the set the post wants
to move around is null for the Lebesgue measure to begin with.

NOT captured: `BV(Ω)` for `Ω ⊆ ℝ^N`, the weak derivative as a Radon measure and its absolutely
continuous part, the jump set `S_u` and its Hausdorff measure, weak convergence in `BV`, Hausdorff
convergence of jump sets, and the modification the post asks for. The statement proved here is one
dimensional.
-/

namespace OMA.S_mo_232456

theorem main : ∀ (f : ℝ → ℝ), LocallyBoundedVariationOn f Set.univ →
    ∀ᵐ x : ℝ, DifferentiableAt ℝ f x := by
  sorry

end OMA.S_mo_232456
