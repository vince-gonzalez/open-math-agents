import Mathlib

/-!
# Every subgroup of an abelian group is normal

Source: https://mathoverflow.net/questions/377107
Credit: @vince-gonzalez

Kronecker's Jugendtraum, Hilbert's twelfth problem, asks for an explicit collection of
complex-valued functions whose values generate the abelian extensions of a given number field `K`,
and the post asks where that programme now stands.

Formalized here is the group-theoretic fact that makes "abelian extension" a well-behaved notion:
every subgroup of an abelian group is normal. The abelian extensions of `K` correspond to subgroups
of an abelian Galois group, and that each such subgroup is automatically normal is why they form a
lattice of fields at all.

NOT captured: there is no number field, no Galois group, no class field theory, no modular or
elliptic function, and no explicit generators of anything. The group here is an arbitrary abelian
group with no arithmetic attached, and Hilbert's twelfth problem is in no part addressed.
-/

namespace OMA.S_mo_377107

theorem main : ∀ (G : Type) [CommGroup G] (H : Subgroup G), H.Normal := by
  sorry

end OMA.S_mo_377107
