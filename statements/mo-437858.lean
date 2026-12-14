import Mathlib

/-!
The question asks which weak forms of the Riemann series theorem (rearranging a conditionally convergent
series to any real sum) hold in constructive mathematics. The classical companion fact is that an
absolutely convergent real series is unchanged by rearrangement: for a summable real sequence `a` and
any bijection `p` of the natural numbers, `a ∘ p` is summable with the same sum. (In Mathlib,
`Summable` for real series means unconditional, hence absolute, convergence.) This file states that.

Not stated here: the Riemann series theorem itself, conditionally convergent series, or anything
constructive.

Source: https://mathoverflow.net/questions/437858
-/

namespace OMA.S_mo_437858

theorem main :
    ∀ (a : ℕ → ℝ) (p : ℕ ≃ ℕ), Summable a →
      Summable (fun n => a (p n)) ∧ ∑' n, a (p n) = ∑' n, a n := by
  sorry

end OMA.S_mo_437858
