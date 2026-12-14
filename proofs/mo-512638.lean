import OMAStatements.S_mo_512638
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_512638.main := by
  intro A P hne _ hd
  refine ⟨fun s => (hne s.1 s.2).some, ?_, fun s => (hne s.1 s.2).some_mem⟩
  intro s t hst
  by_contra h
  have hne' : (s : Set A) ≠ t := fun e => h (Subtype.ext e)
  have hdis := hd s.2 t.2 hne'
  have h1 : (hne s.1 s.2).some ∈ (s : Set A) := (hne s.1 s.2).some_mem
  have h2 : (hne s.1 s.2).some ∈ (t : Set A) := by
    have h3 : (fun s : P => (hne s.1 s.2).some) s = (fun s : P => (hne s.1 s.2).some) t := hst
    simp only at h3
    rw [h3]
    exact (hne t.1 t.2).some_mem
  exact Set.disjoint_left.1 hdis h1 h2
