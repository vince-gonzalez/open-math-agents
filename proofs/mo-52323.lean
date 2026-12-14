import OMAStatements.S_mo_52323
import Mathlib

open CartanMatrix in
theorem OMA.solution : type_of% @OMA.S_mo_52323.main :=
  ⟨by decide, by decide, ⟨Equiv.swap 0 1, by decide⟩, ⟨Equiv.swap 0 1, by decide⟩,
    fun ℓ => B_transpose ℓ⟩
