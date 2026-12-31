import Unified.LocalBranches
import Mathlib.Analysis.Meromorphic.Order

/-!
Polynomial expressions in a real tuple with meromorphic scalar coefficients.
The entries need not be continuous. Analyticity of all power sums gives a
meromorphic scalar for every pairing of two expressions.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart Polynomial

abbrev Tuple (I : Type) := ℝ → I → ℝ

variable {I : Type} {a : ℝ} {p q r : Tuple I}

inductive Expr (p : Tuple I) (a : ℝ) : Tuple I → Prop where
  | const {c : ℝ → ℝ} (h : MeromorphicAt c a) : Expr p a (fun t _ => c t)
  | add {q r} (h : Expr p a q) (k : Expr p a r) : Expr p a (fun t i => q t i + r t i)
  | scale {c : ℝ → ℝ} {q} (m : MeromorphicAt c a) (h : Expr p a q) :
      Expr p a (fun t i => c t * q t i)
  | step {q} (h : Expr p a q) : Expr p a (fun t i => p t i * q t i)

theorem Expr.base : Expr p a p := by
  simpa using (Expr.const (p := p) (MeromorphicAt.const (1:ℝ) a)).step

theorem Expr.mul (h : Expr p a q) (k : Expr p a r) :
    Expr p a (fun t i => q t i * r t i) := by
  induction h with
  | const m => exact k.scale m
  | add _ _ x y => simp only [add_mul]; exact x.add y
  | scale m _ x => simp only [mul_assoc]; exact x.scale m
  | step _ x => simp only [mul_assoc]; exact x.step

theorem Expr.sub (h : Expr p a q) (k : Expr p a r) :
    Expr p a (fun t i => q t i - r t i) := by
  simpa only [neg_one_mul,sub_eq_add_neg] using h.add (k.scale (MeromorphicAt.const (-1:ℝ) a))

theorem Expr.sum {ι : Type} (s : Finset ι) (v : ι → Tuple I)
    (h : ∀ j ∈ s, Expr p a (v j)) : Expr p a (fun t i => ∑ j ∈ s, v j t i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [sum_empty]; exact Expr.const (MeromorphicAt.const _ _)
  | @insert b s hb ih =>
    simp only [sum_insert hb]
    exact (h b (mem_insert_self _ _)).add (ih (fun j hj => h j (mem_insert_of_mem hj)))

theorem Expr.same (h : Expr p a q) {t : ℝ} {i j : I} (e : p t i = p t j) : q t i = q t j := by
  induction h with
  | const _ => rfl
  | add _ _ x y => simp only [x,y]
  | scale _ _ x => simp only [x]
  | step _ x => simp only [x,e]

theorem Expr.eval (h : Expr p a q) (P : ℝ[X]) :
    Expr p a (fun t i => P.eval (q t i)) := by
  induction P using Polynomial.induction_on' with
  | add P Q x y => simp only [eval_add]; exact x.add y
  | monomial n c =>
    simp only [eval_monomial]
    apply Expr.scale (MeromorphicAt.const _ _)
    induction n with
    | zero => simp only [pow_zero]; exact Expr.const (MeromorphicAt.const _ _)
    | succ n ih => simp only [pow_succ]; exact ih.mul h

variable [Fintype I]

theorem Expr.trace (h : Expr p a q) (m : MomentAnalytic p) :
    MeromorphicAt (fun t => ∑ i, q t i) a := by
  suffices ∀ n : ℕ, MeromorphicAt (fun t => ∑ i, q t i * p t i ^ n) a by
    simpa only [pow_zero,mul_one] using this 0
  induction h with
  | const c =>
    intro n
    simp only [← mul_sum]
    exact c.fun_mul (m a n).meromorphicAt
  | add _ _ x y =>
    intro n
    simp only [add_mul,sum_add_distrib]
    exact (x n).fun_add (y n)
  | scale c _ x =>
    intro n
    simp only [mul_assoc,← mul_sum]
    exact c.fun_mul (x n)
  | step _ x =>
    intro n
    apply (x (n+1)).congr
    exact Eventually.of_forall fun t => sum_congr rfl fun i _ => by ring

def pair (q r : Tuple I) (t : ℝ) : ℝ := ∑ i, q t i * r t i

theorem Expr.pairing (h : Expr p a q) (k : Expr p a r) (m : MomentAnalytic p) :
    MeromorphicAt (pair q r) a := (h.mul k).trace m

theorem self_nonneg (q : Tuple I) (t : ℝ) : 0 ≤ pair q q t :=
  sum_nonneg fun _ _ => mul_self_nonneg _

theorem self_zero (q : Tuple I) (t : ℝ) (z : pair q q t = 0) : q t = 0 := by
  ext i
  have he := (sum_eq_zero_iff_of_nonneg (fun j _ => mul_self_nonneg (q t j))).mp z i (mem_univ i)
  exact mul_self_eq_zero.mp he

end Unified.Splitting
