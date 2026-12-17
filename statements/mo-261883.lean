import Mathlib

/-!
# Every subsequence of a convergent sequence has the same limit

Source: https://mathoverflow.net/questions/261883
Credit: @vince-gonzalez

On a compact symplectic manifold `(M, ω)` with compatible almost complex structure `J` and
induced metric `g`, the post takes a sequence of injective `J`-holomorphic curves
`f_ν : C_ν → M` from smooth closed Riemann surfaces, assumes it converges in the sense of
stable maps, and asks about the topology of the limit.

Formalized here is what makes such a limit well defined: if a sequence converges to `a`, then
so does every subsequence, for any strictly increasing reindexing. Gromov convergence is
stated through subsequences, so the limit can only be spoken of because passing to one cannot
change it.

NOT captured: there is no symplectic manifold, no almost complex structure, no Riemann surface
and no holomorphic curve. Nothing here is a stable map, there is no bubbling, no nodal
degeneration and no compactness theorem — the existence of a convergent subsequence, which is
the hard part of Gromov compactness, is assumed here as the hypothesis, not proved. Only the
uniqueness of the limit under reindexing is formalized.
-/

namespace OMA.S_mo_261883

theorem main : ∀ (X : Type) [MetricSpace X] (u : ℕ → X) (a : X) (φ : ℕ → ℕ),
    StrictMono φ → Filter.Tendsto u Filter.atTop (nhds a) →
    Filter.Tendsto (u ∘ φ) Filter.atTop (nhds a) := by
  sorry

end OMA.S_mo_261883
