import Mathlib

/-!
# The continuous image of a compact set is compact

Source: https://mathoverflow.net/questions/157757
Credit: @vince-gonzalez

The post recalls Remmert's theorem, that a holomorphically convex manifold admits a proper
holomorphic map onto a Stein space, and asks what is known about the singularities of that space,
for instance whether its embedding dimension is finite.

Formalized here is the transport property the reduction map supplies: the continuous image of a
compact set is compact. Remmert's map is proper and holomorphic, and local questions about the
target are answered by pushing compact pieces of the source forward along it, which is what this
makes possible.

NOT captured: holomorphic convexity, Stein spaces, properness, the pushforward of the structure
sheaf, singularities and embedding dimension, and the question the post asks about them.
-/

namespace OMA.S_mo_157757

theorem main : ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (s : Set X),
    IsCompact s → Continuous f → IsCompact (f '' s) := by
  sorry

end OMA.S_mo_157757
