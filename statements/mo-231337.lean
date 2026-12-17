import Mathlib

/-!
# A Galois group acts faithfully on the roots

Source: https://mathoverflow.net/questions/231337
Credit: @vince-gonzalez

The post counts `GL₂(ℤ)` classes of integral binary quartic forms of bounded naive height whose
Galois group is contained in the dihedral group of order eight, and asks for the density.

Formalized here is what makes that containment a meaningful condition: the action of the Galois
group of a polynomial on its roots in a splitting field is faithful, so the group embeds in the
permutations of the root set. For a quartic that embedding lands in `S₄`, which is what allows
`Gal(f)` to be compared with a subgroup of `S₄` such as `D₄` at all.

NOT captured: binary quartic forms, the `GL₂(ℤ)` action and its classes, the invariants `I` and `J`
and the naive height, the Bhargava-Shankar counting machinery, the counting function
`N(f; D₄, Z)`, and the density the post asks for.
-/

namespace OMA.S_mo_231337

theorem main : ∀ (F E : Type) [Field F] [Field E] [Algebra F E] (p : Polynomial F)
    [Fact ((p.map (algebraMap F E)).Splits)],
    Function.Injective (Polynomial.Gal.galActionHom p E) := by
  sorry

end OMA.S_mo_231337
