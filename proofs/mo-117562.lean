import OMAStatements.S_mo_117562

-- Problem: The transposition graph of S_n for n = 2 and n = 3
-- Upstream: formal-conjectures statements/mo-117562.lean (declaration OMA.S_mo_117562.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxRecDepth 100000 in
/-- Both halves live inside `Equiv.Perm (Fin 2)` and `Equiv.Perm (Fin 3)`, which are `Fintype`s with
decidable equality, so every quantifier here is finite: 2 permutations and 4 pairs for the first
half, 6 permutations and 36 pairs for the second. `Adj` is a `def`, so instance search will not see
through it on its own - `simp only [Adj]` exposes the `∃ i j, i ≠ j ∧ t = s * Equiv.swap i j`
underneath, and that is decidable too, being an `∃` over `Fin n`.

Checked outside Lean first, by enumerating the permutations and all transpositions:

* `n = 2`: two permutations, one even and one odd, and `Adj 2 s t ↔ s ≠ t` holds with no mismatch
  over the 4 pairs;
* `n = 3`: six permutations, exactly 3 even and 3 odd, and `Adj 3 s t ↔ sign s ≠ sign t` holds with
  no mismatch over all 36 pairs - which is the `K_{3,3}` the question describes.

The reason behind the second one is that multiplying by a transposition flips the sign, and in `S_3`
every odd permutation IS a transposition, so two permutations of unlike sign always differ by one.
The kernel does not need that reason, only the enumeration. -/
theorem OMA.solution : type_of% @OMA.S_mo_117562.main := by
  simp only [OMA.S_mo_117562.Adj]
  decide +kernel
