import Unified.OrthogonalFamily
import Mathlib.Algebra.BigOperators.Field

/-!
The projection onto the polynomial expressions commutes with
multiplication by the tuple. Consequently a nonzero projection entry
forces equality of the two scalar entries.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart

variable {I : Type} [Fintype I] {p q : Tuple I} {a : ℝ} {s : Finset (Tuple I)}

def project (s : Finset (Tuple I)) (q : Tuple I) (t : ℝ) (i : I) :=
  ∑ v ∈ s, pair q v t / pair v v t * v t i

theorem Frame.project_expr (h : Frame p a s) (m : MomentAnalytic p) (hq : Expr p a q) :
    Expr p a (project s q) := by
  apply Expr.sum s (fun v t i => pair q v t / pair v v t * v t i)
  intro v hv
  have e := h.expr v hv
  exact e.scale ((hq.pairing e m).fun_div (e.pairing e m))

theorem Frame.projects (h : Frame p a s) (c : Complete a p s) (m : MomentAnalytic p)
    (hq : Expr p a q) : ∀ᶠ t in 𝓝[≠] a, ∀ i, q t i = project s q t i := by
  classical
  have orth (v) (hv : v ∈ s) :
      ∀ᶠ t in 𝓝[≠] a, pair (fun t i => q t i - project s q t i) v t = 0 := by
    filter_upwards [h.regular] with t ht
    change ∑ i, (q t i - project s q t i) * v t i = 0
    simp only [project,sub_mul,sum_sub_distrib,sum_mul,mul_assoc]
    rw [sub_eq_zero,sum_comm (s := univ) (t := s)]
    simp only [← mul_sum]
    change pair q v t = ∑ w ∈ s, pair q w t / pair w w t * pair w v t
    rw [sum_eq_single_of_mem v hv]
    · exact (div_mul_cancel₀ _ (ht.1 v hv)).symm
    · intro w hw nw
      rw [ht.2 w hw v hv nw,mul_zero]
  filter_upwards [c _ (hq.sub (h.project_expr m hq)) orth] with t ht
  exact fun i => sub_eq_zero.mp (congrFun ht i)

def kernel (s : Finset (Tuple I)) (t : ℝ) (i j : I) : ℝ :=
  ∑ v ∈ s, v t i * v t j / pair v v t

def weighted (p v w : Tuple I) (t : ℝ) :=
  pair (fun t k => p t k * v t k) w t

theorem weighted_symm (p v w : Tuple I) (t : ℝ) : weighted p v w t = weighted p w v t :=
  sum_congr rfl fun _ _ => by ring

theorem kernel_product {t : ℝ}
    (h : ∀ v ∈ s, ∀ i, p t i * v t i = project s (fun u k => p u k * v u k) t i)
    (i j : I) :
    p t i * kernel s t i j =
      ∑ v ∈ s, ∑ w ∈ s, weighted p v w t * w t i * v t j / pair w w t / pair v v t := by
  rw [kernel,mul_sum]
  refine sum_congr rfl fun v hv => ?_
  rw [← mul_div_assoc,← mul_assoc,h v hv,project,sum_mul,sum_div]
  refine sum_congr rfl fun w _ => ?_
  unfold weighted
  ring

theorem Frame.commutes (h : Frame p a s) (c : Complete a p s) (m : MomentAnalytic p) :
    ∀ᶠ t in 𝓝[≠] a, ∀ i j, kernel s t i j ≠ 0 → p t i = p t j := by
  have he : ∀ᶠ t in 𝓝[≠] a, ∀ v ∈ s, ∀ i, p t i * v t i =
      project s (fun u k => p u k * v u k) t i :=
    s.eventually_all.mpr (fun v hv => h.projects c m (h.expr v hv).step)
  filter_upwards [he] with t ht i j k
  apply mul_right_cancel₀ k
  have sym : kernel s t i j = kernel s t j i := sum_congr rfl fun v _ => by rw [mul_comm]
  rw [kernel_product ht,sym,kernel_product ht,sum_comm]
  exact sum_congr rfl fun v _ => sum_congr rfl fun w _ => by rw [weighted_symm]; ring

end Unified.Splitting
