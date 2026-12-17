import OMAStatements.S_mo_393440

-- Problem: Symbol sets of contiguous substrings of a string using every symbol
-- Upstream: formal-conjectures statements/mo-393440.lean (declaration OMA.S_mo_393440.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxRecDepth 1000000 in
/-- Everything here is finite and computable: `best m n` is a `Finset.sup` over the functions
`Fin n → Fin m` that hit every symbol (a `Fintype`), and `subsets s` is the image of a filtered
product of two `Finset.range (n+1)`s, whose membership test `∃ k : Fin n, ...` is decidable over a
finite index. So the kernel can evaluate all ten numbers.

Checked by brute force in exact arithmetic before compiling, over exactly the same surjective
strings:

  best 1 1 = best 1 2 = best 1 3 = best 1 4 = 2
  best 2 2 = best 2 3 = best 2 4 = 4
  best 3 3 = 7,  best 3 4 = 8,  best 4 4 = 11

all matching the claimed values (and `1 + n(n+1)/2` where `m = n`). The largest case is
`m = n = 4`: 256 candidate strings against 15 index pairs each, so the evaluation is small —
`maxRecDepth` is raised for unfolding depth, not for volume. -/
theorem OMA.solution : type_of% @OMA.S_mo_393440.main := by
  decide +kernel
