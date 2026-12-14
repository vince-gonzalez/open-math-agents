import OMAStatements.S_mo_149382
import Mathlib

theorem OMA.solution : type_of% @OMA.S_mo_149382.main := fun _ hn =>
  Polynomial.cyclotomic.irreducible_rat hn
