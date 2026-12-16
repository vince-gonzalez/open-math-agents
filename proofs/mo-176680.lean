import OMAStatements.S_mo_176680
import Mathlib

/-!
On the clique every two distinct vertices are adjacent, so a proper colouring `Fin n → Fin x` is
exactly an injection, and `Fintype.card_embedding_eq` counts those as `Nat.descFactorial x n`.
-/

theorem OMA.solution : type_of% @OMA.S_mo_176680.main := by
  intro n x
  have hfilter :
      OMA.S_mo_176680.properCliqueColourings n x
        = Finset.univ.filter fun c : Fin n → Fin x => Function.Injective c := by
    unfold OMA.S_mo_176680.properCliqueColourings
    apply Finset.filter_congr
    intro c _
    constructor
    · intro h i j hij
      by_contra hne
      exact h i j hne hij
    · intro h i j hij hc
      exact hij (h hc)
  have hcard :
      (Finset.univ.filter fun c : Fin n → Fin x => Function.Injective c).card
        = Fintype.card { c : Fin n → Fin x // Function.Injective c } :=
    (Fintype.card_subtype _).symm
  rw [hfilter, hcard,
    Fintype.card_congr (Equiv.subtypeInjectiveEquivEmbedding (Fin n) (Fin x)),
    Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_fin]
