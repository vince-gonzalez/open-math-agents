import Mathlib

/-!
# A finite-rank integer lattice is a free module

Source: https://mathoverflow.net/questions/370354
Credit: @vince-gonzalez

For a compact connected Lie group `G`, the group `H⁴(BG; ℤ)` is free abelian of finite rank, and the
post asks which of its classes are classical characteristic classes.

Formalized here is the structure that description asserts: `ℤⁿ` is a free `ℤ`-module. "Free abelian
of finite rank" means precisely that the group is isomorphic to some `ℤⁿ`, and freeness is what lets
a class be written in a basis — which is what asking whether it is a characteristic class presumes.

NOT captured: there is no Lie group, no classifying space, no cohomology and no degree four; there
is no characteristic class of any kind, and nothing identifies `H⁴(BG; ℤ)` with `ℤⁿ` for a
particular `n`. Only the freeness of `Fin n → ℤ` over `ℤ` is stated, and the post's question is
untouched.
-/

namespace OMA.S_mo_370354

theorem main : ∀ n : ℕ, Module.Free ℤ (Fin n → ℤ) := by
  sorry

end OMA.S_mo_370354
