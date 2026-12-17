import Mathlib

/-!
# A closed subset of a complete space is complete

Source: https://mathoverflow.net/questions/449367
Credit: @vince-gonzalez

By Cheng–Yau and Mok–Yau a bounded domain `Ω ⊂ ℂⁿ` carries a complete Kähler–Einstein metric
exactly when it is pseudoconvex, and the post asks whether every bounded domain carries a complete
Kähler metric with the Einstein condition dropped.

Formalized here is the source of completeness in such statements: a closed subset of a complete
metric space is itself complete. Completeness of a metric on a domain is what the question turns
on, and for subsets of a complete ambient space it is closedness that supplies it.

NOT captured: there is no complex structure, no Kähler form, no Einstein condition, no
pseudoconvexity and no domain in `ℂⁿ`; nor is the set here bounded, which is the post's standing
hypothesis. A bounded domain is open, not closed, so this does not apply to `Ω` itself — it is the
general principle only, and the post's question is not addressed.
-/

namespace OMA.S_mo_449367

theorem main : ∀ (X : Type) [MetricSpace X] [CompleteSpace X] (s : Set X),
    IsClosed s → CompleteSpace s := by
  sorry

end OMA.S_mo_449367
