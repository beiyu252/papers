import SymmetryOrder.Rate.Shape
import SymmetryOrder.Rate.ClosedTotal

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape

/-!
# The two spherical mass profiles on the same marked three-sphere

The shape of each half is verified before replacing the total
variation by twice an equator mass.
-/

def cap (G ε k r : ℝ) := r^3*(1+ε^2*(2+k*r^2)^2)/(2*G)

theorem derivative (G ε k r : ℝ) :
    HasDerivAt (cap G ε k) (r^2*(3+ε^2*(2+k*r^2)*(6+7*k*r^2))/(2*G)) r := by
  have h := hasDerivAt_id' r
  apply (((h.pow 3).mul ((((((h.pow 2).const_mul k).const_add 2).pow 2).const_mul
    (ε^2)).const_add 1)).div_const (2*G)).congr_deriv
  norm_num
  ring

theorem gradient_sign {r k ε G : ℝ} (hg : 0 < G) (he : 0 < ε) (hb : ε ≤ 1/100)
    (hk : |k| ≤ 1) (hr : r ∈ Icc (0:ℝ) 1) :
    0 ≤ r^2*(3+ε^2*(2+k*r^2)*(6+7*k*r^2))/(2*G) := by
  have hx : |k*r^2| ≤ 1 := by
    rw [abs_mul,abs_of_nonneg (sq_nonneg r)]
    exact mul_le_one₀ hk (sq_nonneg _) (pow_le_one₀ hr.1 hr.2)
  obtain ⟨l,u⟩ := abs_le.mp hx
  have hl : 0 ≤ 2+k*r^2 := by linarith
  have hu : 0 ≤ 6+7*k*r^2+1 := by linarith
  have hv := mul_nonneg (mul_nonneg (sq_nonneg ε) hl) hu
  have hw := mul_le_mul_of_nonneg_left (by linarith : 2+k*r^2 ≤ 3) (sq_nonneg ε)
  have h : 0 ≤ 3+ε^2*(2+k*r^2)*(6+7*k*r^2) := by
    linarith [pow_le_pow_left₀ he.le hb 2]
  positivity

theorem increasing {G ε k : ℝ} (hg : 0 < G) (he : 0 < ε) (hb : ε ≤ 1/100)
    (hk : |k| ≤ 1) : MonotoneOn (cap G ε k) (Icc 0 1) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc 0 1)
  · exact fun x _ => (derivative G ε k x).continuousAt.continuousWithinAt
  · exact fun x _ => (derivative G ε k x).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [(derivative G ε k x).deriv]
    exact gradient_sign hg he hb hk (interior_subset hx)

theorem shape_budget {G ε k : ℝ} (hg : 0 < G) (he : 0 < ε) (hb : ε ≤ 1/100) (hk : |k| ≤ 1) :
    total (fun x => cap G ε k (sin x)) (Icc (0:ℝ) π) = ENNReal.ofReal (2*cap G ε k 1) := by
  have hm := increasing hg he hb hk
  have e : 0 ≤ π/2 := by positivity
  have f : π/2 ≤ π := by linarith [pi_pos]
  have valid (x : ℝ) (a : 0 ≤ x) (b : x ≤ π) : sin x ∈ Icc (0:ℝ) 1 :=
    ⟨sin_nonneg_of_nonneg_of_le_pi a b,sin_le_one x⟩
  have l : MonotoneOn (fun x => cap G ε k (sin x)) (Icc 0 (π/2)) := by
    intro x hx y hy hxy
    exact hm (valid x hx.1 (hx.2.trans f)) (valid y hy.1 (hy.2.trans f))
      (sin_le_sin_of_le_of_le_pi_div_two (by linarith [hx.1,pi_pos]) hy.2 hxy)
  have r : AntitoneOn (fun x => cap G ε k (sin x)) (Icc (π/2) π) := by
    intro x hx y hy hxy
    apply hm (valid y (e.trans hy.1) hy.2) (valid x (e.trans hx.1) hx.2)
    rw [← Real.sin_pi_sub y,← Real.sin_pi_sub x]
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith [hy.2,pi_pos])
      (by linarith [hx.1]) (by linarith)
  simpa only [Real.sin_pi_div_two] using two_sides e f l r (by simp [cap]) (by simp [cap])

theorem profiles (G ε : ℝ) :
    mass G ε 0 = (fun x => cap G ε 1 (sin x)) ∧
    mass G ε π = (fun x => cap G ε (-1) (sin x)) := by
  constructor <;> funext x <;>
    simp [mass,cap,U,Q,R,scale,W,f,fp,drift,wave,Original.scale,Original.f,Original.fp,Original.drift,Real.cos_sq' x] <;> ring

end SymmetryOrder.Rate.Shape
