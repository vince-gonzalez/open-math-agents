import OMAStatements.S_mo_396317
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_396317.main := fun _ _ _ _ h =>
  ⟨isCyclic_of_prime_card h, isSimpleGroup_of_prime_card h⟩
