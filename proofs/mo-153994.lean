import OMAStatements.S_mo_153994
import Mathlib
theorem OMA.solution : type_of% @OMA.S_mo_153994.main := by
  intro V _ _ G _
  refine ⟨SimpleGraph.isSymm_adjMatrix G, fun v => ?_, fun u v h => ?_⟩
  · simp [SimpleGraph.adjMatrix_apply]
  · simp [SimpleGraph.adjMatrix_apply, h]
