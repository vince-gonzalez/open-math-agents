import OMAStatements.S_mo_76941

-- Problem: A cycle alternates in parity exactly when its length is even
-- Upstream: formal-conjectures statements/mo-76941.lean (declaration OMA.S_mo_76941.main)
-- Credit: @vince-gonzalez (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

/-- Walking `0, 1, ..., n-1` around a cycle and asking that consecutive entries differ in parity. For
`i < n - 1` that is automatic, since `(i+1) % n = i + 1` and consecutive naturals always differ in
parity. Everything turns on the wrap-around step `i = n - 1`, where `(i+1) % n = n % n = 0`:

* `n` even makes `n - 1` odd, so the last step compares odd with `0` and the condition holds;
* `n` odd makes `n - 1` even, so the last step compares even with `0` and the condition fails.

That single index is the whole content, which is why the forward direction is proved by instantiating
the hypothesis at `n - 1` rather than by any induction. `omega` discharges the parity arithmetic,
truncated subtraction included. -/
theorem OMA.solution : type_of% @OMA.S_mo_76941.main := by
  intro n hn
  constructor
  · intro h
    by_contra hodd
    have hlast := h (n - 1) (by omega)
    rw [show n - 1 + 1 = n by omega, Nat.mod_self] at hlast
    omega
  · intro he i hi
    rcases Nat.lt_or_ge i (n - 1) with hlt | hge
    · rw [Nat.mod_eq_of_lt (by omega : i + 1 < n)]
      omega
    · have hieq : i = n - 1 := by omega
      subst hieq
      rw [show n - 1 + 1 = n by omega, Nat.mod_self]
      omega
