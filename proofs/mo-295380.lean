import OMAStatements.S_mo_295380
import Mathlib

namespace OMA.S_mo_295380

open Term Relation

def SN (t : Term) : Prop := Acc (fun a b => Step b a) t

theorem SN.of {t} (h : SN t) : StronglyNormalizable t := by
  rintro ⟨r, h0, hr⟩
  have : ∀ t, SN t → ∀ i, r i ≠ t := by
    intro t ht
    induction ht with
    | intro t _ ih => intro i hi; exact ih (r (i+1)) (hi ▸ hr i) (i+1) rfl
  exact this t h 0 h0

/-! substitution lemmas -/
theorem rename_rename (ξ ζ : ℕ → ℕ) (t : Term) :
    rename ζ (rename ξ t) = rename (fun i => ζ (ξ i)) t := by
  induction t generalizing ξ ζ with
  | var i => rfl
  | app s t hs ht => simp [rename, hs, ht]
  | lam t ih =>
    simp only [rename, ih]; congr 2; funext i; cases i <;> rfl

theorem subst_rename (ξ : ℕ → ℕ) (σ : ℕ → Term) (t : Term) :
    subst σ (rename ξ t) = subst (fun i => σ (ξ i)) t := by
  induction t generalizing ξ σ with
  | var i => rfl
  | app s t hs ht => simp [rename, subst, hs, ht]
  | lam t ih =>
    simp only [rename, subst, ih]; congr 2; funext i; cases i <;> rfl

theorem rename_subst (ξ : ℕ → ℕ) (σ : ℕ → Term) (t : Term) :
    rename ξ (subst σ t) = subst (fun i => rename ξ (σ i)) t := by
  induction t generalizing ξ σ with
  | var i => rfl
  | app s t hs ht => simp [rename, subst, hs, ht]
  | lam t ih =>
    simp only [rename, subst, ih]; congr 2; funext i
    cases i with
    | zero => rfl
    | succ i => simp only [up, rename_rename]; rfl

theorem subst_subst (σ τ : ℕ → Term) (t : Term) :
    subst τ (subst σ t) = subst (fun i => subst τ (σ i)) t := by
  induction t generalizing σ τ with
  | var i => rfl
  | app s t hs ht => simp [subst, hs, ht]
  | lam t ih =>
    simp only [subst, ih]; congr 2; funext i
    cases i with
    | zero => rfl
    | succ i => simp only [up, rename_subst, subst_rename]

theorem subst_var (t : Term) : subst var t = t := by
  induction t with
  | var i => rfl
  | app s t hs ht => simp [subst, hs, ht]
  | lam t ih =>
    have : up var = var := by funext i; cases i <;> rfl
    simp only [subst, this, ih]

theorem rename_eq (ξ : ℕ → ℕ) (t : Term) : rename ξ t = subst (fun i => var (ξ i)) t := by
  have h := rename_subst ξ var t
  rw [subst_var] at h; exact h

theorem subst_env (u : Term) (σ : ℕ → Term) (t : Term) :
    subst (cons u var) (subst (up σ) t) = subst (cons u σ) t := by
  rw [subst_subst]; congr 1; funext i
  cases i with
  | zero => rfl
  | succ i => simp only [up, subst_rename]; exact subst_var _

theorem Step.sub {t t' : Term} (h : Step t t') : ∀ σ, Step (subst σ t) (subst σ t') := by
  induction h with
  | beta t u =>
    intro σ
    have h := Step.beta (subst (up σ) t) (subst σ u)
    rw [subst_env] at h
    have e : subst σ (subst (cons u var) t) = subst (cons (subst σ u) σ) t := by
      rw [subst_subst]; congr 1; funext i; cases i <;> rfl
    rw [e]; exact h
  | appL t _ ih => intro σ; exact Step.appL _ (ih σ)
  | appR s _ ih => intro σ; exact Step.appR _ (ih σ)
  | lam _ ih => intro σ; exact Step.lam (ih _)

theorem red_app {s s' t t' : Term} (h : ReflTransGen Step s s') (h' : ReflTransGen Step t t') : ReflTransGen Step (app s t) (app s' t') :=
  (ReflTransGen.lift (fun x => app x t) (fun _ _ h => Step.appL t h) _ _ h).trans
    (ReflTransGen.lift (fun x => app s' x) (fun _ _ h => Step.appR s' h) _ _ h')

theorem red_lam {t t' : Term} (h : ReflTransGen Step t t') : ReflTransGen Step (lam t) (lam t') :=
  ReflTransGen.lift Term.lam (fun _ _ h => Step.lam h) _ _ h

theorem red_rename {t t' : Term} (ξ : ℕ → ℕ) (h : ReflTransGen Step t t') : ReflTransGen Step (rename ξ t) (rename ξ t') :=
  ReflTransGen.lift (p := Step) (rename ξ) (fun a b (h : Step a b) => by
    show Step (rename ξ a) (rename ξ b)
    rw [rename_eq, rename_eq]; exact h.sub _) _ _ h

theorem red_subst (t : Term) : ∀ {σ σ' : ℕ → Term}, (∀ i, ReflTransGen Step (σ i) (σ' i)) →
    ReflTransGen Step (subst σ t) (subst σ' t) := by
  induction t with
  | var i => intro σ σ' h; exact h i
  | app s t hs ht => intro σ σ' h; exact red_app (hs h) (ht h)
  | lam t ih =>
    intro σ σ' h
    refine red_lam (ih fun i => ?_)
    cases i with
    | zero => exact .refl
    | succ i => exact red_rename _ (h i)

theorem step_env (t u : Term) (σ : ℕ → Term) :
    Step (app (subst σ (lam t)) u) (subst (cons u σ) t) := by
  have h := Step.beta (subst (up σ) t) u
  rw [subst_env] at h; exact h

/-! reducibility candidates -/
structure Pre where
  S : Set Term
  sn : ∀ {t}, t ∈ S → SN t
  step : ∀ {t t'}, t ∈ S → Step t t' → t' ∈ S
  ne : S.Nonempty

structure Cand where
  S : Set Term
  sn : ∀ {t}, t ∈ S → SN t
  step : ∀ {t t'}, t ∈ S → Step t t' → t' ∈ S
  neut : ∀ {t}, (∀ b, t ≠ lam b) → (∀ t', Step t t' → t' ∈ S) → t ∈ S

theorem Cand.red (X : Cand) {t t'} (h : t ∈ X.S) (r : ReflTransGen Step t t') : t' ∈ X.S := by
  induction r with
  | refl => exact h
  | tail _ s ih => exact X.step ih s

theorem Cand.var_mem (X : Cand) (i : ℕ) : var i ∈ X.S :=
  X.neut (fun _ h => nomatch h) (fun _ h => nomatch h)

def Cand.pre (X : Cand) : Pre := ⟨X.S, X.sn, X.step, ⟨_, X.var_mem 0⟩⟩

theorem SN.appL {s t : Term} (h : SN (app s t)) : SN s := by
  generalize e : app s t = r at h
  induction h generalizing s with
  | intro r _ ih => subst e; exact ⟨_, fun s' hs => ih _ (Step.appL t hs) rfl⟩

theorem SN.unsub {t : Term} {σ : ℕ → Term} (h : SN (subst σ t)) : SN t := by
  generalize e : subst σ t = r at h
  induction h generalizing t with
  | intro r _ ih => subst e; exact ⟨_, fun t' hs => ih _ (hs.sub σ) rfl⟩

def arrow (A : Pre) (B : Cand) : Cand where
  S := {t | ∀ u ∈ A.S, app t u ∈ B.S}
  sn := fun {t} h => by obtain ⟨u, hu⟩ := A.ne; exact (B.sn (h u hu)).appL
  step := fun h s u hu => B.step (h u hu) (Step.appL u s)
  neut := fun {t} hn h u hu => by
    have hs := A.sn hu
    induction hs with
    | intro u _ ih =>
      refine B.neut (fun _ h => nomatch h) fun t' s => ?_
      cases s with
      | beta b _ => exact absurd rfl (hn b)
      | appL _ s => exact h _ s u hu
      | appR _ s => exact ih _ s (A.step hu s)

def snC : Cand where
  S := {t | SN t}
  sn := id
  step := fun h s => h.inv s
  neut := fun _ h => ⟨_, h⟩

def inter {ι : Type} [Nonempty ι] (F : ι → Cand) : Cand where
  S := {t | ∀ i, t ∈ (F i).S}
  sn := fun h => (F (Classical.arbitrary ι)).sn (h _)
  step := fun h s i => (F i).step (h i) s
  neut := fun hn h i => (F i).neut hn fun t' s => h t' s i

instance : Nonempty Cand := ⟨snC⟩

theorem beta_mem (X : Cand) : ∀ u, SN u → ∀ t, SN t → subst (cons u var) t ∈ X.S →
    app (lam t) u ∈ X.S := by
  intro u hu
  induction hu with
  | intro u hu ihu =>
    intro t ht
    induction ht with
    | intro t ht iht =>
      intro h
      refine X.neut (fun _ h => nomatch h) fun t' s => ?_
      cases s with
      | beta _ _ => exact h
      | appL _ s =>
        cases s with
        | lam s => exact iht _ s (X.step h (s.sub _))
      | appR _ s =>
        refine ihu _ s t ⟨_, ht⟩ (X.red h (red_subst t fun i => ?_))
        cases i with
        | zero => exact .single s
        | succ i => exact .refl

theorem env_mem (X : Cand) {t u : Term} {σ : ℕ → Term} (hu : SN u)
    (h : subst (cons u σ) t ∈ X.S) : app (subst σ (lam t)) u ∈ X.S := by
  rw [← subst_env] at h
  exact beta_mem X u hu _ (X.sn h).unsub h

theorem lam_mem {A : Pre} {B : Cand} {t : Term} {σ : ℕ → Term}
    (h : ∀ u ∈ A.S, subst (cons u σ) t ∈ B.S) : subst σ (lam t) ∈ (arrow A B).S :=
  fun u hu => env_mem B (A.sn hu) (h u hu)

def stepC (X : ℕ → Cand) : Cand := inter fun i => arrow (X i).pre (X (i+1))
def NAT (j : ℕ) : Cand :=
  inter fun X : ℕ → Cand => arrow (stepC X).pre (arrow (X 0).pre (X j))
def PAIR (A B : Cand) : Cand :=
  inter fun X : Cand => arrow (arrow A.pre (arrow B.pre X)).pre X

/-! combinators -/
def Sc : Term := lam (lam (lam (app (var 1) (app (app (var 2) (var 1)) (var 0)))))
def Pr : Term := lam (lam (lam (app (app (var 0) (var 2)) (var 1))))
def K1 : Term := lam (lam (var 1))
def K2 : Term := lam (lam (var 0))

theorem Sc_mem (σ) (i : ℕ) : subst σ Sc ∈ (arrow (NAT i).pre (NAT (i+1))).S :=
  lam_mem fun u hu X => lam_mem fun s hs => lam_mem fun z hz =>
    show app s (app (app u s) z) ∈ (X (i+1)).S from hs i _ (hu X s hs z hz)

theorem Pr_mem (σ) (A B : Cand) : subst σ Pr ∈ (arrow A.pre (arrow B.pre (PAIR A B))).S :=
  lam_mem fun a ha => lam_mem fun b hb X => lam_mem fun k hk =>
    show app (app k a) b ∈ X.S from hk a ha b hb

theorem K1_mem (σ) (A B : Cand) : subst σ K1 ∈ (arrow A.pre (arrow B.pre A)).S :=
  lam_mem fun a ha => lam_mem fun _ _ => show a ∈ A.S from ha
theorem K2_mem (σ) (A B : Cand) : subst σ K2 ∈ (arrow A.pre (arrow B.pre B)).S :=
  lam_mem fun _ _ => lam_mem fun b hb => show b ∈ B.S from hb

theorem subst_iter (σ) (n : ℕ) (s z : Term) :
    subst σ (iter n s z) = iter n (subst σ s) (subst σ z) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, subst, ih]

theorem subst_church (σ) (n : ℕ) : subst σ (church n) = church n := by
  simp only [church, subst, subst_iter]; rfl

theorem rename_church (ξ) (n : ℕ) : rename ξ (church n) = church n := by
  rw [rename_eq, subst_church]

theorem church_mem (n : ℕ) : church n ∈ (NAT n).S := by
  intro X
  rw [← subst_church var n]
  refine lam_mem fun s hs => lam_mem fun z hz => ?_
  rw [subst_iter]
  show iter n s z ∈ (X n).S
  induction n with
  | zero => exact hz
  | succ n ih => exact hs n _ ih

theorem church_app (n : ℕ) (s z : Term) : ReflTransGen Step (app (app (church n) s) z) (iter n s z) := by
  have h1 := step_env (lam (iter n (var 1) (var 0))) s var
  have h2 := step_env (iter n (var 1) (var 0)) z (cons s var)
  rw [subst_var] at h1
  rw [subst_iter] at h2
  exact (ReflTransGen.single (Step.appL z h1)).trans (.single h2)

theorem Sc_red (σ) {u : Term} {j : ℕ} (h : ReflTransGen Step u (church j)) :
    ReflTransGen Step (app (subst σ Sc) u) (church (j+1)) := by
  refine (red_app .refl h).trans ((ReflTransGen.single (step_env _ _ _)).trans ?_)
  show ReflTransGen Step (lam (lam (app (var 1) (app (app (rename Nat.succ (rename Nat.succ (church j)))
    (var 1)) (var 0))))) _
  rw [rename_church, rename_church]
  exact red_lam (red_lam (red_app .refl (church_app j _ _)))

theorem Pr_red (σ) (a b k : Term) :
    ReflTransGen Step (app (app (app (subst σ Pr) a) b) k) (app (app k a) b) :=
  ((ReflTransGen.single (Step.appL _ (Step.appL _ (step_env _ _ _)))).trans
    (.single (Step.appL _ (step_env _ _ _)))).trans (.single (step_env _ _ _))

theorem K1_red (σ) (a b : Term) : ReflTransGen Step (app (app (subst σ K1) a) b) a :=
  (ReflTransGen.single (Step.appL _ (step_env _ _ _))).trans (.single (step_env _ _ _))
theorem K2_red (σ) (a b : Term) : ReflTransGen Step (app (app (subst σ K2) a) b) b :=
  (ReflTransGen.single (Step.appL _ (step_env _ _ _))).trans (.single (step_env _ _ _))

/-! primitive recursion -/
def Comp {n : ℕ} (f : List.Vector ℕ n → ℕ) (t : Term) : Prop :=
  (∀ (v : List.Vector ℕ n) σ, (∀ i : Fin n, σ i ∈ (NAT (v.get i)).S) →
    subst σ t ∈ (NAT (f v)).S) ∧
  (∀ (v : List.Vector ℕ n) σ, (∀ i : Fin n, ReflTransGen Step (σ i) (church (v.get i))) →
    ReflTransGen Step (subst σ t) (church (f v)))

def precEnv : ℕ → Term
  | 0 => app (var 0) K1
  | 1 => app (var 0) K2
  | i + 2 => var (i + 2)

def precStep (tg : Term) : Term :=
  lam (app (app Pr (app Sc (app (var 0) K1))) (subst precEnv tg))

def precT (tf tg : Term) : Term :=
  app (app (app (var 0) (precStep tg))
    (app (app Pr (church 0)) (subst (fun i => var (i+1)) tf))) K2

theorem comp_prec {n : ℕ} {f : List.Vector ℕ n → ℕ} {g : List.Vector ℕ (n+2) → ℕ} {tf tg : Term}
    (hf : Comp f tf) (hg : Comp g tg) :
    Comp (fun v : List.Vector ℕ (n+1) =>
      v.head.rec (f v.tail) fun y IH => g (y ::ᵥ IH ::ᵥ v.tail)) (precT tf tg) := by
  constructor
  · intro v σ hσ
    set h : ℕ → ℕ := fun m => Nat.rec (f v.tail) (fun y IH => g (y ::ᵥ IH ::ᵥ v.tail)) m with hh
    have h0 : σ 0 ∈ (NAT v.head).S := by simpa using hσ 0
    have ht : ∀ i : Fin n, σ (i+1) ∈ (NAT (v.tail.get i)).S := fun i => by
      rw [List.Vector.get_tail_succ]; exact hσ i.succ
    have hp0 : subst σ (app (app Pr (church 0)) (subst (fun i => var (i+1)) tf))
        ∈ (PAIR (NAT 0) (NAT (h 0))).S := by
      refine Pr_mem σ _ _ _ ?_ _ ?_
      · rw [subst_church]; exact church_mem 0
      · rw [subst_subst]; exact hf.1 v.tail _ ht
    have hs : subst σ (precStep tg) ∈ (stepC fun i => PAIR (NAT i) (NAT (h i))).S := by
      intro i
      refine lam_mem fun p hp => ?_
      have h1 : app p (subst (cons p σ) K1) ∈ (NAT i).S := hp _ _ (K1_mem _ _ _)
      have h2 : app p (subst (cons p σ) K2) ∈ (NAT (h i)).S := hp _ _ (K2_mem _ _ _)
      refine Pr_mem _ _ _ _ (Sc_mem _ i _ h1) _ ?_
      rw [subst_subst]
      refine hg.1 (i ::ᵥ h i ::ᵥ v.tail) _ fun j => ?_
      refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun j => ?_) j) j
      · exact h1
      · exact h2
      · have := ht j
        simpa [subst, cons, precEnv] using this
    exact h0 (fun i => PAIR (NAT i) (NAT (h i))) _ hs _ hp0 _ _ (K2_mem σ _ _)
  · intro v σ hσ
    set h : ℕ → ℕ := fun m => Nat.rec (f v.tail) (fun y IH => g (y ::ᵥ IH ::ᵥ v.tail)) m with hh
    have h0 : ReflTransGen Step (σ 0) (church v.head) := by simpa using hσ 0
    have ht : ∀ i : Fin n, ReflTransGen Step (σ (i+1)) (church (v.tail.get i)) := fun i => by
      rw [List.Vector.get_tail_succ]; exact hσ i.succ
    have key : ∀ m, ∃ τ a b, ReflTransGen Step (iter m (subst σ (precStep tg))
        (subst σ (app (app Pr (church 0)) (subst (fun i => var (i+1)) tf))))
        (app (app (subst τ Pr) a) b) ∧ ReflTransGen Step a (church m) ∧ ReflTransGen Step b (church (h m)) := by
      intro m
      induction m with
      | zero =>
        refine ⟨σ, _, _, .refl, ?_, ?_⟩
        · rw [subst_church]
        · rw [subst_subst]; exact hf.2 v.tail _ ht
      | succ m ih =>
        obtain ⟨τ, a, b, hr, ha, hb⟩ := ih
        set p := app (app (subst τ Pr) a) b with hp
        have h1 : ReflTransGen Step (app p (subst (cons p σ) K1)) (church m) :=
          ((Pr_red _ _ _ _).trans (K1_red _ _ _)).trans ha
        have h2 : ReflTransGen Step (app p (subst (cons p σ) K2)) (church (h m)) :=
          ((Pr_red _ _ _ _).trans (K2_red _ _ _)).trans hb
        refine ⟨cons p σ, _, _, (red_app .refl hr).trans (.single (step_env _ _ _)),
          Sc_red _ h1, ?_⟩
        rw [subst_subst]
        refine hg.2 (m ::ᵥ h m ::ᵥ v.tail) _ fun j => ?_
        refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun j => ?_) j) j
        · exact h1
        · exact h2
        · have := ht j
          simpa [subst, cons, precEnv] using this
    obtain ⟨τ, a, b, hr, _, hb⟩ := key v.head
    refine (red_app (((red_app (red_app h0 .refl) .refl).trans (church_app _ _ _)).trans hr)
      .refl).trans ?_
    exact ((Pr_red _ _ _ _).trans (K2_red _ _ _)).trans hb

theorem comp_exists {n : ℕ} {f : List.Vector ℕ n → ℕ} (hf : Nat.Primrec' f) : ∃ t, Comp f t := by
  induction hf with
  | zero =>
    refine ⟨church 0, fun v σ _ => ?_, fun v σ _ => ?_⟩
    · rw [subst_church]; exact church_mem 0
    · rw [subst_church]
  | succ =>
    refine ⟨app Sc (var 0), fun v σ h => ?_, fun v σ h => ?_⟩
    · exact Sc_mem σ _ _ (by simpa [subst, Cand.pre] using h 0)
    · exact Sc_red σ (by simpa [subst] using h 0)
  | get i => exact ⟨var i, fun v σ h => h i, fun v σ h => h i⟩
  | @comp m n f g _ _ ihf ihg =>
    obtain ⟨tf, hf⟩ := ihf
    choose tg hg using ihg
    refine ⟨subst (fun i => if h : i < n then tg ⟨i, h⟩ else var 0) tf,
      fun v σ h => ?_, fun v σ h => ?_⟩
    · rw [subst_subst]
      refine hf.1 _ _ fun i => ?_
      simpa using (hg i).1 v σ h
    · rw [subst_subst]
      refine hf.2 _ _ fun i => ?_
      simpa using (hg i).2 v σ h
  | prec _ _ ihf ihg =>
    obtain ⟨tf, hf⟩ := ihf
    obtain ⟨tg, hg⟩ := ihg
    exact ⟨_, comp_prec hf hg⟩

theorem comp_two {T : ℕ → ℕ → ℕ} (hT : Primrec₂ T) : ∃ t,
    (∀ n k σ, σ 0 ∈ (NAT n).S → σ 1 ∈ (NAT k).S → subst σ t ∈ (NAT (T n k)).S) ∧
    (∀ n k σ, ReflTransGen Step (σ 0) (church n) → ReflTransGen Step (σ 1) (church k) →
      ReflTransGen Step (subst σ t) (church (T n k))) := by
  obtain ⟨t, h1, h2⟩ := comp_exists (Nat.Primrec'.prim_iff₂.2 hT)
  refine ⟨t, fun n k σ hn hk => ?_, fun n k σ hn hk => ?_⟩
  · exact h1 (n ::ᵥ k ::ᵥ List.Vector.nil) σ (Fin.forall_fin_two.2 ⟨hn, hk⟩)
  · exact h2 (n ::ᵥ k ::ᵥ List.Vector.nil) σ (Fin.forall_fin_two.2 ⟨hn, hk⟩)

/-! the search loop -/
def rhoT : ℕ → Term
  | 0 => var 2
  | _ + 1 => var 0
def rhoP : ℕ → Term
  | 0 => var 4
  | _ + 1 => var 2
def loopB (tP : Term) : Term := lam (lam (subst rhoP tP))
def loopA : Term := lam (app (app (var 0) (var 0)) (app Sc (var 1)))
def loopBody (tT tP : Term) : Term :=
  app (app (app (subst rhoT tT) (loopB tP)) loopA) (var 1)
def loopW (tT tP : Term) : Term := lam (lam (loopBody tT tP))

def varPre : Pre where
  S := {t | ∃ i, t = var i}
  sn := by rintro _ ⟨i, rfl⟩; exact snC.var_mem i
  step := by rintro _ _ ⟨i, rfl⟩ h; exact nomatch h
  ne := ⟨var 0, 0, rfl⟩

theorem var_loop_sn (i : ℕ) {t : Term} (ht : SN t) : SN (app (app (var i) (var i)) t) :=
  (arrow snC.pre (arrow snC.pre snC)).var_mem i (var i) (snC.var_mem i) t ht

theorem body_sn {T P : ℕ → ℕ → ℕ} {tT tP : Term}
    (hT : ∀ n k σ, σ 0 ∈ (NAT n).S → σ 1 ∈ (NAT k).S → subst σ tT ∈ (NAT (T n k)).S)
    (hP : ∀ n k σ, σ 0 ∈ (NAT n).S → σ 1 ∈ (NAT k).S → subst σ tP ∈ (NAT (P n k)).S)
    {n k : ℕ} {σ : ℕ → Term} (hσ : σ 0 ∈ (NAT n).S) (U : Pre) {u κ : Term} (hu : u ∈ U.S)
    (hκ : κ ∈ (NAT k).S)
    (ha : T n k = 0 → ∀ u' ∈ U.S, ∀ τ, SN (app (app u' u') (app (subst τ Sc) κ))) :
    SN (subst (cons κ (cons u σ)) (loopBody tT tP)) := by
  set e := cons κ (cons u σ) with he
  let C : Cand := arrow U snC
  let X : ℕ → Cand := fun i => if i = 0 then (if T n k = 0 then C else snC) else C
  have hB : subst e (loopB tP) ∈ (stepC X).S := by
    intro i
    refine lam_mem fun y _ => ?_
    show subst (cons y e) (lam (subst rhoP tP)) ∈ C.S
    refine lam_mem fun w _ => ?_
    rw [subst_subst]
    exact (NAT (P n k)).sn (hP n k _ hσ hκ)
  have hA : subst e loopA ∈ (X 0).S := by
    by_cases h0 : T n k = 0
    · have : X 0 = C := by simp [X, h0]
      rw [this]
      exact lam_mem fun u' hu' => ha h0 u' hu' _
    · have : X 0 = snC := by simp [X, h0]
      rw [this]
      refine (arrow varPre snC).sn (lam_mem ?_)
      rintro _ ⟨i, rfl⟩
      exact var_loop_sn i ((NAT (k+1)).sn (Sc_mem _ k κ hκ))
  have hTm : subst e (subst rhoT tT) ∈ (NAT (T n k)).S := by
    rw [subst_subst]; exact hT n k _ hσ hκ
  have hX : X (T n k) = C := by
    by_cases h0 : T n k = 0 <;> simp [X, h0]
  have := hTm X _ hB _ hA
  rw [hX] at this
  exact this u hu

theorem solve (f : ℕ → ℕ) (hf : Computable f) : ∃ F : Term, Defines F f ∧ StronglyTotal F := by
  obtain ⟨c, hc⟩ := Nat.Partrec.Code.exists_code.1 (Partrec.nat_iff.1 hf)
  let T : ℕ → ℕ → ℕ := fun n k => Encodable.encode (Nat.Partrec.Code.evaln k c n)
  let P : ℕ → ℕ → ℕ := fun n k => (T n k).pred
  have pT : Primrec₂ T := Primrec.encode.comp
    (Nat.Partrec.Code.primrec_evaln.comp
      ((Primrec.snd.pair (Primrec.const c)).pair Primrec.fst))
  have pP : Primrec₂ P := Primrec.pred.comp pT
  have ev : ∀ n, Nat.Partrec.Code.eval c n = Part.some (f n) := fun n => by rw [hc]; rfl
  have ex : ∀ n, ∃ k, T n k ≠ 0 := fun n => by
    have : f n ∈ Nat.Partrec.Code.eval c n := by rw [ev]; exact Part.mem_some _
    obtain ⟨k, hk⟩ := Nat.Partrec.Code.evaln_complete.1 this
    refine ⟨k, ?_⟩
    have hk' : Nat.Partrec.Code.evaln k c n = some (f n) := hk
    simp [T, hk']
  have val : ∀ n k, T n k ≠ 0 → P n k = f n := fun n k h => by
    cases hk : Nat.Partrec.Code.evaln k c n with
    | none => simp [T, hk] at h
    | some x =>
      have := Nat.Partrec.Code.evaln_sound (show x ∈ Nat.Partrec.Code.evaln k c n from hk)
      rw [ev] at this
      simp [P, T, hk, Part.mem_some_iff.1 this]
  obtain ⟨tT, hT, rT⟩ := comp_two pT
  obtain ⟨tP, hP, rP⟩ := comp_two pP
  refine ⟨lam (app (app (loopW tT tP) (loopW tT tP)) (church 0)), fun n => ?_, fun n => ?_⟩
  · -- values
    classical
    set k0 := Nat.find (ex n) with hk0
    have hk0' : T n k0 ≠ 0 := Nat.find_spec (ex n)
    have hlt : ∀ k < k0, T n k = 0 := fun k h => not_not.1 (Nat.find_min (ex n) h)
    set σ := cons (church n) var with hσ
    set W := subst σ (loopW tT tP) with hW
    have claim : ∀ d k, k + d = k0 → ∀ κ, ReflTransGen Step κ (church k) →
        ReflTransGen Step (app (app W W) κ) (church (f n)) := by
      intro d
      induction d with
      | zero =>
        intro k hk κ hκ
        have hk0' : T n k ≠ 0 := by rwa [show k = k0 by omega]
        have s : ReflTransGen Step (app (app W W) κ) (subst (cons κ (cons W σ)) (loopBody tT tP)) :=
          (ReflTransGen.single (Step.appL _ (step_env _ _ _))).trans (.single (step_env _ _ _))
        refine s.trans ?_
        set e := cons κ (cons W σ) with he
        have hTr : ReflTransGen Step (subst e (subst rhoT tT)) (church (T n k)) := by
          rw [subst_subst]; exact rT n k _ .refl hκ
        obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero hk0'
        rw [hj] at hTr
        have r1 : ReflTransGen Step (app (app (subst e (subst rhoT tT)) (subst e (loopB tP))) (subst e loopA))
            (iter (j+1) (subst e (loopB tP)) (subst e loopA)) :=
          (red_app (red_app hTr .refl) .refl).trans (church_app _ _ _)
        refine (red_app r1 .refl).trans ?_
        refine (ReflTransGen.single (Step.appL _ (step_env _ _ _))).trans
          ((ReflTransGen.single (step_env _ _ _)).trans ?_)
        rw [subst_subst, ← val n k hk0']
        exact rP n k _ .refl hκ
      | succ d ih =>
        intro k hk κ hκ
        have s : ReflTransGen Step (app (app W W) κ) (subst (cons κ (cons W σ)) (loopBody tT tP)) :=
          (ReflTransGen.single (Step.appL _ (step_env _ _ _))).trans (.single (step_env _ _ _))
        refine s.trans ?_
        set e := cons κ (cons W σ) with he
        have hTr : ReflTransGen Step (subst e (subst rhoT tT)) (church (T n k)) := by
          rw [subst_subst]; exact rT n k _ .refl hκ
        rw [hlt k (by omega)] at hTr
        have r1 : ReflTransGen Step (app (app (subst e (subst rhoT tT)) (subst e (loopB tP))) (subst e loopA))
            (subst e loopA) :=
          (red_app (red_app hTr .refl) .refl).trans (church_app _ _ _)
        refine (red_app r1 .refl).trans ((ReflTransGen.single (step_env _ _ _)).trans ?_)
        exact ih (k+1) (by omega) _ (Sc_red _ hκ)
    have h1 := step_env (app (app (loopW tT tP) (loopW tT tP)) (church 0)) (church n) var
    rw [subst_var] at h1
    refine (ReflTransGen.single h1).trans ?_
    have := claim k0 0 (by omega) (church 0) .refl
    rw [← subst_church σ 0] at this
    exact this
  · -- strong normalization
    classical
    apply SN.of
    set k0 := Nat.find (ex n) with hk0
    have hk0' : T n k0 ≠ 0 := Nat.find_spec (ex n)
    set σ := cons (church n) var with hσ
    have hσ0 : σ 0 ∈ (NAT n).S := church_mem n
    set W := subst σ (loopW tT tP) with hW
    have hWsn : SN W := by
      refine (arrow varPre (arrow (NAT 0).pre snC)).sn (lam_mem fun u hu => lam_mem fun κ hκ => ?_)
      refine body_sn hT hP hσ0 varPre hu hκ fun _ u' hu' τ => ?_
      obtain ⟨i, rfl⟩ := hu'
      exact var_loop_sn i ((NAT 1).sn (Sc_mem _ 0 κ hκ))
    let U : Pre := ⟨{u | ReflTransGen Step W u}, fun {t} h => snC.red hWsn h, fun h s => h.tail s, ⟨W, .refl⟩⟩
    have claim : ∀ d k, k + d = k0 → ∀ κ ∈ (NAT k).S, SN (app (app W W) κ) := by
      intro d
      induction d with
      | zero =>
        intro k hk κ hκ
        have hk0' : T n k ≠ 0 := by rwa [show k = k0 by omega]
        refine env_mem (arrow (NAT k).pre snC) hWsn (lam_mem fun κ' hκ' => ?_) κ hκ
        exact body_sn hT hP hσ0 U .refl hκ' fun h => absurd h hk0'
      | succ d ih =>
        intro k hk κ hκ
        refine env_mem (arrow (NAT k).pre snC) hWsn (lam_mem fun κ' hκ' => ?_) κ hκ
        refine body_sn hT hP hσ0 U .refl hκ' fun _ u' hu' τ => ?_
        exact snC.red (ih (k+1) (by omega) _ (Sc_mem τ k κ' hκ'))
          (red_app (red_app hu' hu') .refl)
    have h := claim k0 0 (by omega) (church 0) (church_mem 0)
    rw [← subst_church σ 0] at h
    have := env_mem snC (σ := var) (t := app (app (loopW tT tP) (loopW tT tP)) (church 0))
      (u := church n) ((NAT n).sn (church_mem n)) h
    rw [subst_var] at this
    exact this

end OMA.S_mo_295380

theorem OMA.solution : type_of% @OMA.S_mo_295380.main :=
  OMA.S_mo_295380.solve
