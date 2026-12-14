import OMAStatements.S_mo_132059
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_132059.main :=
  ⟨fun p _ n hn => GaloisField.card p n hn, fun _ _ _ => inferInstance⟩
