import Mathlib

/-!
# A linear functional is additive

Source: https://mathoverflow.net/questions/57958
Credit: @vince-gonzalez

In *Géométrie Microlocale* Verdier states a theorem about a vector space `E`, a constructible
complex `F` on `E`, and a linear form `ℓ`, and the post asks about its status and proof.

Formalized here is the defining property of the object the theorem is indexed by: a linear form is
additive. Verdier's theorem is stated for a linear form `ℓ` on `E`, whose level sets foliate `E`
into parallel hyperplanes; that structure — and hence the specialization along `ℓ` the theorem
describes — comes from additivity together with homogeneity.

NOT captured: there is no constructible complex, no sheaf, no microlocalization, no specialization
and no characteristic cycle; nothing of Verdier's theorem is stated or proved. Only additivity of a
linear map into the ground field appears, with homogeneity not even spelled out separately.
-/

namespace OMA.S_mo_57958

theorem main : ∀ (K V : Type) [Field K] [AddCommGroup V] [Module K V]
    (f : V →ₗ[K] K) (x y : V), f (x + y) = f x + f y := by
  sorry

end OMA.S_mo_57958
