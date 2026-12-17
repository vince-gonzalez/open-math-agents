import OMAStatements.S_mo_46039

-- Problem: The curve y^2 = x^3 - x over the field of five elements
-- Upstream: formal-conjectures statements/mo-46039.lean (declaration OMA.S_mo_46039.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Three finite claims about `y^2 = x^3 - x` over `ZMod 5`, all evaluable: `ZMod 5` is a field with
computable inverse, equality in it is decidable, and the point count ranges over 25 pairs.

Checked outside Lean first:

* `1728 * (4 * (-1)^3) * (4 * (-1)^3)⁻¹`: here `4 * (-1)^3 = 1` in `ZMod 5`, so the inverse is `1` and
  the product is `1728 ≡ 3 ≡ -2`. The `j`-invariant expression collapses because the denominator
  happens to be a unit - worth checking rather than assuming, since an inverse in `ZMod n` is only
  meaningful when it is.
* The map `(x, y) ↦ (-x, 2y)` sends the curve to itself and squares to `(x, -y)`: no failures among
  the points.
* Seven affine points, as claimed. -/
theorem OMA.solution : type_of% @OMA.S_mo_46039.main := by
  decide
