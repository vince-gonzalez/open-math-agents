import Mathlib

/-!
# The convex hull of a set of points is convex

Source: https://mathoverflow.net/questions/143046
Credit: @vince-gonzalez

The post asks whether there is software that draws an abstract Euclidean polyhedral surface
— an orientable compact surface of arbitrary genus obtained by gluing convex Euclidean
polygons — inside `E³`, and notes the question as posed is vague about which realization is
wanted.

Formalized here is the property each face of such a surface has, and which the gluing data
presumes: the convex hull of a set of points in the Euclidean plane is a convex set. A face
given by its vertices is exactly that hull, so convexity of the pieces is automatic and only
the gluing carries information.

NOT captured: there is no surface, no gluing, no genus, no orientability, and no embedding
into `E³`. Nothing here is compact or even finite — the hull is taken of an arbitrary set —
and no drawing algorithm or realization result is produced. Only the convexity of a single
face is formalized.
-/

namespace OMA.S_mo_143046

theorem main : ∀ (s : Set (EuclideanSpace ℝ (Fin 2))), Convex ℝ (convexHull ℝ s) := by
  sorry

end OMA.S_mo_143046
