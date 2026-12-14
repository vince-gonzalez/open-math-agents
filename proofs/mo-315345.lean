import OMAStatements.S_mo_315345
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_315345.main := fun _ _ _ h =>
  NumberField.abs_discr_gt_two h
