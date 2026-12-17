import Mathlib

/-!
# A character is a class function

Source: https://mathoverflow.net/questions/316910
Credit: @vince-gonzalez

The post works with the degrees of the irreducible monomial characters of a finite group with
nilpotent commutator subgroup, and the "good" monomial characters induced from a subgroup carrying
a character of non-coprime degree.

Formalized here is the property that makes all of this well posed: the character of a finite
dimensional representation is constant on conjugacy classes, so it is a class function. Degrees,
induction and restriction of characters are all operations on class functions, and conjugation
invariance is what the whole apparatus is built on.

NOT captured: monomial characters, irreducibility, the degree set `mcd(G)`, induction from a
subgroup, the "good" condition, nilpotent commutator subgroups, metabelian groups, and the
extension to a normal Sylow subgroup the post asks about.
-/

namespace OMA.S_mo_316910

theorem main : ∀ (k G : Type) [Field k] [Group G] (V : FDRep k G) (g h : G),
    V.character (h * g * h⁻¹) = V.character g := by
  sorry

end OMA.S_mo_316910
