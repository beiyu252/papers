import Unified.ReachablePolynomial
import Mathlib.Analysis.Complex.Convex

/-!
A finite number of turns restores every labelled root of a given tuple.
Work on a left half-plane. The initial point for comparison can be the
earlier of any two coincident returns. No order of a permutation has to
be guessed.
-/
noncomputable section
namespace Unified.Monodromy

open BranchModel LogPeriods

def half (r : ℝ) : Set ℂ := {s | s.re < r}

theorem half_open (r : ℝ) : IsOpen (half r) := isOpen_lt Complex.continuous_re continuous_const

theorem half_convex (r : ℝ) : Convex ℝ (half r) := convex_halfSpace_re_lt r

theorem half_point (r : ℝ) : ((r-1 : ℝ) : ℂ) ∈ half r := by
  change (((r-1 : ℝ) : ℂ)).re < r
  rw [Complex.ofReal_re]
  linarith

theorem turn_mem {r : ℝ} (s : ℂ) (m : ℕ) :
    s + m * period ∈ half r ↔ s ∈ half r := by
  simp [half,period]

theorem turn_exp (s : ℂ) (m : ℕ) : Complex.exp (s + m * period) = Complex.exp s :=
  Complex.exp_periodic.nat_mul m s

def Repeats (r : ℝ) (q : ℕ) (f : ℂ → ℂ) : Prop :=
  ∀ s ∈ half r, f (s + q * period) = f s

theorem repeat_of_finite {X : Type} [Finite X] (f : ℕ → X) :
    ∃ m q : ℕ, 0 < q ∧ f (m+q) = f m := by
  suffices h : ∀ a b, a < b → f a = f b → ∃ m q : ℕ, 0 < q ∧ f (m+q) = f m by
    obtain ⟨a,b,ne,e⟩ := Finite.exists_ne_map_eq_of_infinite f
    exact (lt_or_gt_of_ne ne).elim (fun t => h a b t e) (fun t => h b a t e.symm)
  intro a b lt e
  exact ⟨a,b-a,Nat.sub_pos_of_lt lt,by rwa [Nat.add_sub_of_le lt.le,eq_comm]⟩

variable {I : Type} [Fintype I] {P : I → Curve} {a : ℂ} {b : I → ℂ}
    {A : ℂ → ℂ} {r : ℝ} {L : I → ℂ → ℂ}

theorem rotated {p : Curve} {M : ℂ → ℂ} (h : LogSection p (A ∘ Complex.exp) (half r) M)
    (q : ℕ) : LogSection p (A ∘ Complex.exp) (half r) (fun s => M (s + q * period)) := by
  refine ⟨fun s hs => (h.hol _ ((turn_mem s q).mpr hs)).comp_of_eq
    (analyticAt_id.fun_add (analyticAt_const (v := (q : ℂ) * period))) rfl,?_⟩
  intro s hs
  have e := h.root _ ((turn_mem s q).mpr hs)
  simpa only [Function.comp_apply,turn_exp] using e

theorem first_return (o : Origin P a b) (u : Region P (A ∘ Complex.exp) (half r))
    (sec : ∀ i, LogSection (P i) (A ∘ Complex.exp) (half r) (L i))
    (reach : ∀ s ∈ half r, Chain P a b (A (Complex.exp s)) (logs L s)) :
    ∃ q : ℕ, 0 < q ∧ ∀ i, Repeats r q (Complex.exp ∘ L i) := by
  let t : ℂ := ((r-1 : ℝ) : ℂ)
  have ht : t ∈ half r := half_point r
  let f (m : ℕ) : Labels P a b (A (Complex.exp t)) := by
    have h := reach _ ((turn_mem t m).mpr ht)
    rw [turn_exp] at h
    exact ⟨_,(mem_tuples o.root (u.reg t ht)).mpr ⟨_,h,rfl⟩⟩
  obtain ⟨m,q,pos,e⟩ := repeat_of_finite f
  have h : vals (logs L (t + (m+q : ℕ) * period)) = vals (logs L (t + m * period)) :=
    congrArg Subtype.val e
  rw [Nat.cast_add,add_mul,← add_assoc] at h
  have mem := (turn_mem t m).mpr ht
  refine ⟨q,pos,fun i => ?_⟩
  exact (rotated (sec i) q).exp_common (sec i) u.op u.cv.isPreconnected mem
    (u.reg _ mem i) (u.hol _ mem).continuousAt (congrFun h i)

theorem height_repeats {k : I → ℤ} (hk : Annihilates P a b k)
    (reach : ∀ s ∈ half r, Chain P a b (A (Complex.exp s)) (logs L s))
    {q : ℕ} (rep : ∀ i, Repeats r q (Complex.exp ∘ L i)) :
    Repeats r q (height k L) := by
  intro s hs
  have h := reach _ ((turn_mem s q).mpr hs)
  rw [turn_exp] at h
  exact agree_height hk h (reach s hs) (funext fun i => rep i _ hs)

end Unified.Monodromy
