import Mathlib

/-!
# The exponential turns a sum into a product

Source: https://mathoverflow.net/questions/222747
Credit: @vince-gonzalez

The post has a family of probability measures on a filtered space, locally dominated by a sigma
finite measure, and asks how to turn the exponential family form of the Radon-Nikodym derivative
into a semimartingale.

Formalized here is the identity that makes an exponential family factorize: the exponential of a
finite sum is the product of the exponentials. The likelihood of an exponential family over a
partition of the time interval is a product because of this, and that multiplicative structure is
what lets the density be treated as a multiplicative functional and so as a candidate
semimartingale.

NOT captured: filtered spaces and right continuity, the family of measures and its parameter, local
domination and Radon-Nikodym derivatives, semimartingales and their decomposition, and the
modification the post asks for.
-/

namespace OMA.S_mo_222747

theorem main : ∀ (ι : Type) (s : Finset ι) (f : ι → ℝ),
    Real.exp (∑ i ∈ s, f i) = ∏ i ∈ s, Real.exp (f i) := by
  sorry

end OMA.S_mo_222747
