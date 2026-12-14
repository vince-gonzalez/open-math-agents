import OMAStatements.S_mo_437858
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_437858.main := fun a p h =>
  ⟨(Equiv.summable_iff p).2 h, Equiv.tsum_eq p a⟩
