import Mathlib

/-!
# A sum of non-negative reals is non-negative

Source: https://mathoverflow.net/questions/365268
Credit: @vince-gonzalez

In April 2017 Schoen and Yau posted their solution of the time-symmetric positive mass theorem in
all dimensions, and the post asks about the structure of that proof.

Formalized here is the form of its conclusion: a sum of non-negative quantities is non-negative.
The positive mass theorem asserts that the ADM mass of an asymptotically flat manifold of
non-negative scalar curvature is non-negative, and proofs of it exhibit the mass as an accumulation
of non-negative local contributions — this is why such a decomposition yields the sign.

NOT captured: there is no manifold, no asymptotic flatness, no scalar curvature and no ADM mass;
there is no minimal hypersurface, no slicing and no dimensional induction, which is the actual
content of Schoen and Yau's argument. Non-negativity here is a hypothesis about two real numbers,
not a conclusion about geometry.
-/

namespace OMA.S_mo_365268

theorem main : ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → 0 ≤ a + b := by
  sorry

end OMA.S_mo_365268
