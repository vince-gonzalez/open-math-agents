import Mathlib

/-!
# The abelianization of a group is commutative

Source: https://mathoverflow.net/questions/220069
Credit: @vince-gonzalez

The post asks for an algorithm computing the profinite closure of a product of two finitely
generated subgroups of a free metabelian group, noting that such products need not be closed.

Formalized here is the construction the class of metabelian groups is defined through: the universal
abelian quotient of a group is commutative. A metabelian group is one whose derived subgroup is
abelian, that is, one that becomes abelian after two such quotients, and this is the fact that makes
that quotient abelian at each step.

NOT captured: free metabelian groups and their rank, the profinite topology, LERF and RZ₂, finitely
generated subgroups and their products, closures, and the algorithm the post asks for.
-/

namespace OMA.S_mo_220069

theorem main : ∀ (G : Type) [Group G] (x y : Abelianization G), x * y = y * x := by
  sorry

end OMA.S_mo_220069
