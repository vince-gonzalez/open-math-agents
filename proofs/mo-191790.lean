import OMAStatements.S_mo_191790
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_191790.main := by
  intro F _ _ d p q
  exact map_add (Polynomial.hilbertPoly_linearMap F d) p q
