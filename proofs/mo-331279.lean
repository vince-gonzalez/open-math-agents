import OMAStatements.S_mo_331279

-- Problem: Minimize number of lattice paths below a given path
-- Upstream: formal-conjectures statements/mo-331279.lean (declaration OMA.S_mo_331279.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- A closed finite check of the Lindström–Gessel–Viennot determinant formula at the small
endpoints the question recalls: `k ∈ Finset.Icc 1 4` and `a ∈ Finset.range 4`.

Everything quantified is a finite type: `lam` and `mu` range over `Fin k → Fin (a + 1)`, the
count is a `Finset.card`, and `Matrix.det` of a `k × k` integer matrix with `k ≤ 4` is a sum
over the 24 permutations of `Fin 4` at worst. So the whole statement is decidable.

Checked beforehand outside Lean: over all 121 monotone `lam` arising for these `k` and `a`,
the number of monotone `mu ≤ lam` equals the determinant every time, with no mismatch. -/
theorem OMA.solution : type_of% @OMA.S_mo_331279.main := by
  set_option maxRecDepth 1000000 in decide +kernel
