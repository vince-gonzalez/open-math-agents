import OMAStatements.S_mo_220910
import Mathlib

namespace OMA.P_mo_220910

open OMA.S_mo_220910 Finset SimpleGraph

/-- Pulling a graph back along `e : Fin m ↪ V`: the clique or anticlique that `Arrows m s t` gives
there is one of `G`, inside the range of `e`. -/
lemma pull {V : Type*} {m s t : ℕ} (h : Arrows m s t) (G : SimpleGraph V) (e : Fin m ↪ V) :
    (∃ S : Finset V, G.IsNClique s S ∧ ∀ x ∈ S, x ∈ Set.range e) ∨
      ∃ S : Finset V, Gᶜ.IsNClique t S := by
  rcases h (G.comap e) with ⟨S, hS⟩ | ⟨S, hS⟩
  · left
    refine ⟨S.map e, (hS.map (f := e)).mono (map_comap_le e G), ?_⟩
    intro x hx
    obtain ⟨a, -, rfl⟩ := Finset.mem_map.mp hx
    exact ⟨a, rfl⟩
  · right
    refine ⟨S.map e, (hS.map (f := e)).mono ?_⟩
    intro x y hxy
    rw [map_adj] at hxy
    obtain ⟨a, b, hab, rfl, rfl⟩ := hxy
    rw [compl_adj] at hab ⊢
    exact ⟨fun h => hab.1 (e.injective h), by simpa using hab.2⟩

/-- Swapping the roles of cliques and independent sets. -/
lemma arrows_symm {n s t : ℕ} (h : Arrows n s t) : Arrows n t s := by
  intro G
  rcases h Gᶜ with ⟨S, hS⟩ | ⟨S, hS⟩
  · exact Or.inr ⟨S, hS⟩
  · exact Or.inl ⟨S, by rwa [compl_compl] at hS⟩

/-- More vertices only help. -/
lemma arrows_mono {k k' s t : ℕ} (h : Arrows k s t) (hk : k ≤ k') : Arrows k' s t := by
  intro G
  rcases pull h G ⟨Fin.castLE hk, Fin.castLE_injective hk⟩ with ⟨S, hS, -⟩ | ⟨S, hS⟩
  · exact Or.inl ⟨S, hS⟩
  · exact Or.inr ⟨S, hS⟩

/-- `R(2, k) ≤ k`: a graph on `k` vertices has an edge, or all `k` vertices are independent. -/
lemma arrows_two (k : ℕ) : Arrows k 2 k := by
  intro G
  by_cases h : ∃ a b, G.Adj a b
  · obtain ⟨a, b, hab⟩ := h
    left
    refine ⟨{a, b}, ?_⟩
    have hne : a ≠ b := hab.ne
    rw [isNClique_iff]
    refine ⟨?_, by simp [hne]⟩
    rw [coe_pair]
    exact (isClique_pair).mpr fun _ => hab
  · push Not at h
    right
    refine ⟨univ, ?_⟩
    rw [isNClique_iff]
    refine ⟨?_, by simp⟩
    intro x _ y _ hxy
    rw [compl_adj]
    exact ⟨hxy, h x y⟩

/-- The step at a vertex `v` with `m` neighbours in `W`: an `s`-clique among them gives an
`(s + 1)`-clique with `v`. -/
lemma nbr {N m s T : ℕ} (h : Arrows m s T) (G : SimpleGraph (Fin N)) (v : Fin N)
    (W : Finset (Fin N)) (hW : ∀ w ∈ W, G.Adj v w) (hc : m ≤ W.card) :
    (∃ S, G.IsNClique (s + 1) S) ∨ ∃ S, Gᶜ.IsNClique T S := by
  obtain ⟨W', hW'sub, hW'card⟩ := Finset.exists_subset_card_eq hc
  let e : Fin m ↪ Fin N := (W'.orderEmbOfFin hW'card).toEmbedding
  have he : ∀ i, G.Adj v (e i) := fun i =>
    hW _ (hW'sub (W'.orderEmbOfFin_mem hW'card i))
  rcases pull h G e with ⟨S, hS, hSr⟩ | ⟨S, hS⟩
  · left
    refine ⟨insert v S, hS.insert fun b hb => ?_⟩
    obtain ⟨i, rfl⟩ := hSr b hb
    exact he i
  · exact Or.inr ⟨S, hS⟩

/-- Degrees of `G` and of its complement at a vertex add up to `N - 1`. -/
lemma deg_add {N : ℕ} (G : SimpleGraph (Fin N)) [DecidableRel G.Adj] (v : Fin N) :
    G.degree v + Gᶜ.degree v = N - 1 := by
  have h1 := G.degree_compl (v := v)
  have h2 := G.degree_lt_card_verts v
  simp only [Fintype.card_fin] at h1 h2
  omega

/-- The recursion `R(s + 1, t + 1) ≤ R(s, t + 1) + R(s + 1, t)`. -/
lemma arrows_rec {m n s t : ℕ} (hpos : 0 < m + n) (h1 : Arrows m s (t + 1))
    (h2 : Arrows n (s + 1) t) : Arrows (m + n) (s + 1) (t + 1) := by
  intro G
  classical
  let v : Fin (m + n) := ⟨0, hpos⟩
  have hsum := deg_add G v
  by_cases hd : m ≤ G.degree v
  · exact nbr h1 G v (G.neighborFinset v) (fun w hw => (G.mem_neighborFinset v w).mp hw) hd
  · have hcd : n ≤ Gᶜ.degree v := by omega
    rcases nbr (arrows_symm h2) Gᶜ v (Gᶜ.neighborFinset v)
        (fun w hw => (Gᶜ.mem_neighborFinset v w).mp hw) hcd with ⟨S, hS⟩ | ⟨S, hS⟩
    · exact Or.inr ⟨S, hS⟩
    · exact Or.inl ⟨S, by rwa [compl_compl] at hS⟩

/-- The parity refinement: when both `m` and `n` are even, `m + n - 1` vertices suffice. -/
lemma arrows_rec_even {m n s t : ℕ} (hm0 : 0 < m) (hn0 : 0 < n) (hm : Even m) (hn : Even n)
    (h1 : Arrows m s (t + 1)) (h2 : Arrows n (s + 1) t) :
    Arrows (m + n - 1) (s + 1) (t + 1) := by
  intro G
  classical
  by_cases hA : ∃ v, m ≤ G.degree v
  · obtain ⟨v, hv⟩ := hA
    exact nbr h1 G v (G.neighborFinset v) (fun w hw => (G.mem_neighborFinset v w).mp hw) hv
  by_cases hB : ∃ v, n ≤ Gᶜ.degree v
  · obtain ⟨v, hv⟩ := hB
    rcases nbr (arrows_symm h2) Gᶜ v (Gᶜ.neighborFinset v)
        (fun w hw => (Gᶜ.mem_neighborFinset v w).mp hw) hv with ⟨S, hS⟩ | ⟨S, hS⟩
    · exact Or.inr ⟨S, hS⟩
    · exact Or.inl ⟨S, by rwa [compl_compl] at hS⟩
  push Not at hA hB
  exfalso
  have hdeg : ∀ v, G.degree v = m - 1 := fun v => by
    have := deg_add G v
    have := hA v
    have := hB v
    omega
  have hs := G.sum_degrees_eq_twice_card_edges
  simp only [hdeg, Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul] at hs
  obtain ⟨a, rfl⟩ := hm
  obtain ⟨b, rfl⟩ := hn
  have hodd : Odd ((a + a + (b + b) - 1) * (a + a - 1)) :=
    Nat.odd_mul.mpr ⟨⟨a + b - 1, by omega⟩, ⟨a - 1, by omega⟩⟩
  rw [hs] at hodd
  exact (Nat.not_even_iff_odd.mpr hodd) (even_two_mul _)

/-! ### Lower bounds: circulant graphs -/

/-- The circulant graph on `Fin n` joining `i ≠ j` when `i - j` or `j - i` (mod `n`) lies in `D`. -/
def circ (n : ℕ) (D : Finset ℕ) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel fun i j => (i.val + n - j.val) % n ∈ D

instance (n : ℕ) (D : Finset ℕ) : DecidableRel (circ n D).Adj := fun i j =>
  inferInstanceAs (Decidable (i ≠ j ∧ ((i.val + n - j.val) % n ∈ D ∨ (j.val + n - i.val) % n ∈ D)))

lemma no_clique {n k : ℕ} (H : SimpleGraph (Fin n)) [DecidableRel H.Adj]
    (hc : ∀ S ∈ (univ : Finset (Fin n)).powersetCard k, ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ ¬ H.Adj a b) :
    ∀ S, ¬ H.IsNClique k S := by
  intro S hS
  obtain ⟨a, ha, b, hb, hab, hn⟩ := hc S (mem_powersetCard.mpr ⟨subset_univ _, hS.card_eq⟩)
  exact hn (hS.isClique (Finset.mem_coe.mpr ha) (Finset.mem_coe.mpr hb) hab)

lemma no_anticlique {n k : ℕ} (H : SimpleGraph (Fin n)) [DecidableRel H.Adj]
    (hc : ∀ S ∈ (univ : Finset (Fin n)).powersetCard k, ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ H.Adj a b) :
    ∀ S, ¬ Hᶜ.IsNClique k S := by
  intro S hS
  obtain ⟨a, ha, b, hb, hab, hn⟩ := hc S (mem_powersetCard.mpr ⟨subset_univ _, hS.card_eq⟩)
  exact ((compl_adj H a b).mp (hS.isClique (Finset.mem_coe.mpr ha) (Finset.mem_coe.mpr hb) hab)).2 hn

lemma not_arrows {n s t : ℕ} (H : SimpleGraph (Fin n)) (h1 : ∀ S, ¬ H.IsNClique s S)
    (h2 : ∀ S, ¬ Hᶜ.IsNClique t S) : ¬ Arrows n s t := fun h =>
  (h H).elim (fun ⟨S, hS⟩ => h1 S hS) (fun ⟨S, hS⟩ => h2 S hS)

lemma isLeast_of {n s t : ℕ} (hn : 0 < n) (hup : Arrows n s t) (hlow : ¬ Arrows (n - 1) s t) :
    IsLeast {k | Arrows k s t} n :=
  ⟨hup, fun k hk => by
    by_contra hlt
    exact hlow (arrows_mono hk (by simp only [Set.mem_ofPred_eq] at *; omega))⟩

/-- `R(3,3) > 5`: the 5-cycle. -/
lemma low33 : ¬ Arrows 5 3 3 :=
  not_arrows (circ 5 {1, 4})
    (no_clique _ (by decide +kernel)) (no_anticlique _ (by decide +kernel))

/-- `R(3,4) > 8`: the circulant graph on `ℤ/8` with jumps `±1, 4`. -/
lemma low34 : ¬ Arrows 8 3 4 :=
  not_arrows (circ 8 {1, 4, 7})
    (no_clique _ (by decide +kernel)) (no_anticlique _ (by decide +kernel))

/-- `R(3,5) > 13`: the circulant graph on `ℤ/13` with jumps `±1, ±5`. -/
lemma low35 : ¬ Arrows 13 3 5 :=
  not_arrows (circ 13 {1, 5, 8, 12})
    (no_clique _ (by decide +kernel)) (no_anticlique _ (by decide +kernel))

/-- `R(4,4) > 17`: the Paley graph on `ℤ/17` (jumps are the nonzero squares mod 17). -/
lemma low44 : ¬ Arrows 17 4 4 :=
  not_arrows (circ 17 {1, 2, 4, 8, 9, 13, 15, 16})
    (no_clique _ (by decide +kernel)) (no_anticlique _ (by decide +kernel))

/-! ### Upper bounds -/

lemma up33 : Arrows 6 3 3 :=
  arrows_rec (m := 3) (n := 3) (s := 2) (t := 2) (by norm_num) (arrows_two 3)
    (arrows_symm (arrows_two 3))

lemma up34 : Arrows 9 3 4 :=
  arrows_rec_even (m := 4) (n := 6) (s := 2) (t := 3) (by norm_num) (by norm_num)
    (by decide) (by decide) (arrows_two 4) up33

lemma up35 : Arrows 14 3 5 :=
  arrows_rec (m := 5) (n := 9) (s := 2) (t := 4) (by norm_num) (arrows_two 5) up34

lemma up44 : Arrows 18 4 4 :=
  arrows_rec (m := 9) (n := 9) (s := 3) (t := 3) (by norm_num) up34 (arrows_symm up34)

end OMA.P_mo_220910

open OMA.P_mo_220910 in
theorem OMA.solution : type_of% @OMA.S_mo_220910.main :=
  ⟨isLeast_of (by norm_num) up33 low33, isLeast_of (by norm_num) up34 low34,
    isLeast_of (by norm_num) up35 low35, isLeast_of (by norm_num) up44 low44⟩
