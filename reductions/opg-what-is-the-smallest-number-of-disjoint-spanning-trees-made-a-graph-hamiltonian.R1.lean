import OMAStatements.S_opg_what_is_the_smallest_number_of_disjoint_spanning_trees_made_a_graph_hamiltonian

/-!
# Conjunction split of `opg-what-is-the-smallest-number-of-disjoint-spanning-trees-made-a-graph-hamiltonian`

The target `main` is a conjunction of 2 separate claims. Each claim is one hypothesis below, and
`main` reassembles them with the anonymous constructor.
-/

namespace OMA.R_opg_what_is_the_smallest_number_of_disjoint_spanning_trees_made_a_graph_hamiltonian_R1

open SimpleGraph Finset
open scoped BigOperators
open OMA.S_opg_what_is_the_smallest_number_of_disjoint_spanning_trees_made_a_graph_hamiltonian

/-- The first conjunct of `main`. -/
def H1 : Prop :=
  noUniformSpanningTreePackingBound

/-- The second conjunct of `main`. -/
def H2 : Prop :=
  noUniformOneTreePackingBound

theorem main : H1 → H2 → type_of% @OMA.S_opg_what_is_the_smallest_number_of_disjoint_spanning_trees_made_a_graph_hamiltonian.main := by
  intro h1 h2
  exact ⟨h1, h2⟩

end OMA.R_opg_what_is_the_smallest_number_of_disjoint_spanning_trees_made_a_graph_hamiltonian_R1
