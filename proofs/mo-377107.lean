import OMAStatements.S_mo_377107
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_377107.main := fun n _ K _ _ _ =>
  ⟨⟨IsCyclotomicExtension.Rat.galEquivZMod n K⟩, IsCyclotomicExtension.isAbelianGalois {n} ℚ K⟩
