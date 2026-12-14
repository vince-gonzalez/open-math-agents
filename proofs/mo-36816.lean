import OMAStatements.S_mo_36816
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_36816.main := fun n =>
  (MvPolynomial.esymmAlgEquiv (Fin n) ℚ (Fintype.card_fin n)).bijective
