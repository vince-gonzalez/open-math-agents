import OMAStatements.S_wp_convex_uniform_5_polytopes_find_and_classify_the_complete_set_of_these_shapes

/-!
# Conjunction split of `wp-convex-uniform-5-polytopes-find-and-classify-the-complete-set-of-these-shapes`

The target `main` is a conjunction of 4 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_wp_convex_uniform_5_polytopes_find_and_classify_the_complete_set_of_these_shapes_R1

open OMA.S_wp_convex_uniform_5_polytopes_find_and_classify_the_complete_set_of_these_shapes

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  (∀ i : Fin 6, ∑ j, vertex i j = 0)

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  (∀ c : Fin 6 → ℝ, (∑ i, c i)=0 → (∑ i, c i • vertex i)=0 → ∀ i, c i=0)

/-- The third conjunct of `main`. -/
def H3 : Prop :=
  (∀ i j : Fin 6, i ≠ j → ∑ k, (vertex i k-vertex j k)^2=72)

/-- The fourth conjunct of `main`. -/
def H4 : Prop :=
  (∀ i j : Fin 6, ∃ σ : Equiv.Perm (Fin 6), ∀ k, vertex i k = vertex j (σ k))

theorem main : H1 → H2 → H3 → H4 → type_of% @OMA.S_wp_convex_uniform_5_polytopes_find_and_classify_the_complete_set_of_these_shapes.main := by
  intro h1 h2 h3 h4
  exact ⟨h1, h2, h3, h4⟩

end OMA.R_wp_convex_uniform_5_polytopes_find_and_classify_the_complete_set_of_these_shapes_R1
