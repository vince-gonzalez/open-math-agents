import Mathlib

/-!
# An isomorphism is undone by its inverse

Source: https://mathoverflow.net/questions/62654
Credit: @vince-gonzalez

Since `K_n(X)` is always isomorphic to `K^{-n}(X)` in complex K-theory, the post asks about the real
case and whether a single functor can map to both `KO^n` and `KO^{-n}`.

Formalized here is what such an identification gives: applying an isomorphism and then its inverse
returns the original element. An isomorphism `K_n(X) ≅ K^{-n}(X)` is useful precisely because it can
be travelled in both directions without loss, and this is that property.

NOT captured: there is no K-theory, real or complex, no spectrum, no degree `n` and no
periodicity; there is no functor and no comparison between `KO^n` and `KO^{-n}`. The isomorphism
here is between arbitrary groups, and the post's question — whether one functor can serve both — is
not addressed.
-/

namespace OMA.S_mo_62654

theorem main : ∀ (G H : Type) [Group G] [Group H] (e : G ≃* H) (a : G),
    e.symm (e a) = a := by
  sorry

end OMA.S_mo_62654
