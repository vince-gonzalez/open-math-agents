import OMAStatements.S_mo_160467

-- Problem: When does alpha^i*beta^j - alpha^j*beta^i + ... vanish
-- Upstream: formal-conjectures statements/mo-160467.lean (declaration OMA.S_mo_160467.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

set_option maxHeartbeats 1000000 in
/-- Write `A = α ^ i`, `B = α ^ j`, `C = β ^ i`, `D = β ^ j`. Nothing below needs to know that these
are powers, so they are fixed as atoms at the start and the integer exponents never have to be
reasoned about again - which also keeps `ring` away from `zpow`.

The first conjunct is then a formal identity:
`A*D - B*C + C - D + B - A = (A-1)*(D-1) - (C-1)*(B-1)`, true by expanding.

The second conjunct is the real content, and it is linear algebra in disguise. The two conditions
`c₁ * α ^ i + c₂ * β ^ i = c₁ + c₂` and `c₁ * α ^ j + c₂ * β ^ j = c₁ + c₂` say exactly

    c₁ * (A - 1) + c₂ * (C - 1) = 0        c₁ * (B - 1) + c₂ * (D - 1) = 0

so the quantity in question is the determinant of that 2x2 system, and the claim is the standard
one: it vanishes iff the system has a solution other than `(0, 0)`.

Backwards is elimination: `(D-1) * E₁ - (C-1) * E₂` leaves `c₁ * det = 0`, and `(A-1) * E₂ -
(B-1) * E₁` leaves `c₂ * det = 0`, so whichever of `c₁`, `c₂` is nonzero forces `det = 0`.

Forwards needs the witness, and it is the usual one with two degenerate cases:
* if `(C-1, A-1) ≠ (0,0)`, take `(c₁, c₂) = (-(C-1), A-1)`; the first equation holds by `ring` and
  the second is precisely `det = 0`;
* if `A = C = 1` the first equation is free, so take `(c₁, c₂) = (-(D-1), B-1)` for the second;
* if also `B = D = 1` both equations are free and `(1, 0)` serves.

The hypotheses `α ≠ 0`, `β ≠ 0`, `i ≠ 0`, `j ≠ 0`, `i ≠ j` are not needed for either direction; they
restrict the statement without being used, which is worth saying plainly rather than appearing to
have smuggled something in. -/
theorem OMA.solution : type_of% @OMA.S_mo_160467.main := by
  intro α β i j _hα _hβ _hi _hj _hij
  set A := α ^ i with hA
  set B := α ^ j with hB
  set C := β ^ i with hC
  set D := β ^ j with hD
  refine ⟨by ring, ?_, ?_⟩
  · intro h0
    by_cases h1 : C - 1 = 0 ∧ A - 1 = 0
    · by_cases h2 : D - 1 = 0 ∧ B - 1 = 0
      · refine ⟨1, 0, Or.inl one_ne_zero, ?_, ?_⟩
        · have hA1 : A = 1 := by linear_combination h1.2
          have hC1 : C = 1 := by linear_combination h1.1
          rw [hA1, hC1]; ring
        · have hB1 : B = 1 := by linear_combination h2.2
          have hD1 : D = 1 := by linear_combination h2.1
          rw [hB1, hD1]; ring
      · refine ⟨-(D - 1), B - 1, ?_, ?_, ?_⟩
        · rcases not_and_or.mp h2 with h | h
          · exact Or.inl (by
              first
                | exact neg_ne_zero.mpr h
                | simpa using h
                | (intro hx; exact h (by linear_combination -hx)))
          · exact Or.inr h
        · have hA1 : A = 1 := by linear_combination h1.2
          have hC1 : C = 1 := by linear_combination h1.1
          rw [hA1, hC1]; ring
        · ring
    · refine ⟨-(C - 1), A - 1, ?_, ?_, ?_⟩
      · rcases not_and_or.mp h1 with h | h
        · exact Or.inl (by
            first
              | exact neg_ne_zero.mpr h
              | simpa using h
              | (intro hx; exact h (by linear_combination -hx)))
        · exact Or.inr h
      · ring
      · linear_combination h0
  · rintro ⟨c₁, c₂, hne, e1, e2⟩
    have E1 : c₁ * (A - 1) + c₂ * (C - 1) = 0 := by linear_combination e1
    have E2 : c₁ * (B - 1) + c₂ * (D - 1) = 0 := by linear_combination e2
    have hc1 : c₁ * (A * D - B * C + C - D + B - A) = 0 := by
      linear_combination (D - 1) * E1 - (C - 1) * E2
    have hc2 : c₂ * (A * D - B * C + C - D + B - A) = 0 := by
      linear_combination (A - 1) * E2 - (B - 1) * E1
    rcases hne with h | h
    · exact (mul_eq_zero.mp hc1).resolve_left h
    · exact (mul_eq_zero.mp hc2).resolve_left h
