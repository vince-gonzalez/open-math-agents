import Mathlib

/-!
Is every total computable function definable by a strongly total lambda term?

In the untyped pure lambda calculus let `c_n = λ s z. s^n z` be the Church numerals. Call a term
`F` strongly total if `F c_n` is strongly normalizable for every `n`. Is every total computable
function `f : ℕ → ℕ` definable by a strongly total term, i.e. is there a strongly total `F` such
that `F c_n` normalizes to `c_{f n}` for every `n`?

Source: https://mathoverflow.net/questions/295380
Already answered there, affirmatively: https://mathoverflow.net/a/515896
The statement below is that affirmative answer. Terms are written with de Bruijn indices.
-/

namespace OMA.S_mo_295380

/-- Untyped pure lambda terms, with de Bruijn indices. -/
inductive Term : Type
  | var : ℕ → Term
  | app : Term → Term → Term
  | lam : Term → Term

open Term

/-- A renaming, carried under one binder. -/
def liftRen (ξ : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | i + 1 => ξ i + 1

/-- Renaming of the free variables of a term. -/
def rename : (ℕ → ℕ) → Term → Term
  | ξ, var i => var (ξ i)
  | ξ, app s t => app (rename ξ s) (rename ξ t)
  | ξ, lam t => lam (rename (liftRen ξ) t)

/-- A substitution, carried under one binder. -/
def up (σ : ℕ → Term) : ℕ → Term
  | 0 => var 0
  | i + 1 => rename Nat.succ (σ i)

/-- Simultaneous capture-avoiding substitution. -/
def subst : (ℕ → Term) → Term → Term
  | σ, var i => σ i
  | σ, app s t => app (subst σ s) (subst σ t)
  | σ, lam t => lam (subst (up σ) t)

/-- The substitution sending variable `0` to `u` and variable `i + 1` to `σ i`. -/
def cons (u : Term) (σ : ℕ → Term) : ℕ → Term
  | 0 => u
  | i + 1 => σ i

/-- One step of beta reduction, anywhere in a term. -/
inductive Step : Term → Term → Prop
  | beta (t u : Term) : Step (app (lam t) u) (subst (cons u var) t)
  | appL {s s' : Term} (t : Term) : Step s s' → Step (app s t) (app s' t)
  | appR (s : Term) {t t' : Term} : Step t t' → Step (app s t) (app s t')
  | lam {t t' : Term} : Step t t' → Step (lam t) (lam t')

/-- `s` applied `n` times to `z`. -/
def iter : ℕ → Term → Term → Term
  | 0, _, z => z
  | n + 1, s, z => app s (iter n s z)

/-- The Church numeral `c_n = λ s z. s^n z`. -/
def church (n : ℕ) : Term := lam (lam (iter n (var 1) (var 0)))

/-- A term is strongly normalizable if no infinite reduction sequence starts from it. -/
def StronglyNormalizable (t : Term) : Prop :=
  ¬ ∃ r : ℕ → Term, r 0 = t ∧ ∀ i, Step (r i) (r (i + 1))

/-- `F` is strongly total if `F c_n` is strongly normalizable for every `n`. -/
def StronglyTotal (F : Term) : Prop := ∀ n, StronglyNormalizable (app F (church n))

/-- `F` defines `f` if `F c_n` reduces to the normal form `c_{f n}` for every `n`. -/
def Defines (F : Term) (f : ℕ → ℕ) : Prop :=
  ∀ n, Relation.ReflTransGen Step (app F (church n)) (church (f n))

/-- Every total computable function is definable by a strongly total term. -/
theorem main : ∀ f : ℕ → ℕ, Computable f → ∃ F : Term, Defines F f ∧ StronglyTotal F := by
  sorry

end OMA.S_mo_295380
