import OMAStatements.S_mo_86990
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_86990.main :=
  ⟨fun K _ _ _ => IsCyclotomicExtension.Rat.three_pid (K := K),
    fun K _ _ _ => IsCyclotomicExtension.Rat.five_pid (K := K)⟩
