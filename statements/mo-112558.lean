import Mathlib

/-!
# Graded multiplication lands in the sum of the degrees

Source: https://mathoverflow.net/questions/112558
Credit: @vince-gonzalez

Over an algebraically closed field `k` and an Artin–Schelter regular algebra `A`, the post
asks whether the semistable finitely generated graded `A`-modules with a fixed Hilbert
polynomial `H(t)` form a bounded family, modules being identified up to torsion. The asker
expects this to fail for general AS-regular algebras and asks which hypotheses save it.

Formalized here is the grading itself, which is what makes a Hilbert polynomial meaningful:
for a set-like grading `A : ι → S` with graded multiplication, `gi ∈ A i` and `gj ∈ A j`
imply `gi * gj ∈ A (i + j)`. Degrees add, so each graded piece is well defined and can be
counted.

NOT captured: nothing here is Artin–Schelter regular — no Gorenstein condition, no finite
global dimension, no polynomial growth. There is no Hilbert polynomial, no semistability, no
torsion quotient, and no boundedness statement. The moduli question the post raises is not
addressed; only the bookkeeping the grading provides is.
-/

namespace OMA.S_mo_112558

theorem main : ∀ (ι R S : Type) [Mul R] [Add ι] [SetLike S R] (A : ι → S) [SetLike.GradedMul A]
    (i j : ι) (gi gj : R), gi ∈ A i → gj ∈ A j → gi * gj ∈ A (i + j) := by
  sorry

end OMA.S_mo_112558
