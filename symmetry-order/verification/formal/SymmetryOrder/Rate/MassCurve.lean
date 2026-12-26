import SymmetryOrder.Rate.TwoRates
import SymmetryOrder.Rate.ClosedTotal

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Mass curves for the two perpendicular families of round cuts
-/

structure Curve where
  A : ℝ
  D : ℝ
  E : ℝ
  one : 1 ≤ A
  nonneg : 0 ≤ D
  small : D ≤ 1/10
  pos : 0 ≤ E

namespace Curve

variable (u : Curve) {C : ℝ}

def coeff (z : ℝ) := u.A-u.D*z+u.E*z^2
def mass (C r : ℝ) := C*r^3*u.coeff (r^2)
def slope (C r : ℝ) := C*r^2*(3*u.A-5*u.D*r^2+7*u.E*r^4)

theorem derivative (C r : ℝ) :
    HasDerivAt (u.mass C) (u.slope C r) r := by
  have h := hasDerivAt_id' r
  apply (((h.pow 3).const_mul C).mul
    (((hasDerivAt_const r u.A).sub ((h.pow 2).const_mul u.D)).add
    (((h.pow 2).pow 2).const_mul u.E))).congr_deriv
  unfold slope
  norm_num
  ring

theorem increasing (hC : 0 < C) : MonotoneOn (u.mass C) (Icc 0 1) := by
  apply monotoneOn_of_deriv_nonneg (convex_Icc 0 1)
  · exact fun x _ => (u.derivative C x).continuousAt.continuousWithinAt
  · exact fun x _ => (u.derivative C x).differentiableAt.differentiableWithinAt
  · intro x hx
    rw [(u.derivative C x).deriv,slope]
    have h : x ∈ Icc (0:ℝ) 1 := interior_subset hx
    have s := mul_le_of_le_one_right u.nonneg ((show x^2 ≤ 1 from pow_le_one₀ h.1 h.2))
    have e := mul_nonneg u.pos (show 0 ≤ x^4 by positivity)
    have t : 0 ≤ 3*u.A-5*u.D*x^2+7*u.E*x^4 := by linarith [u.one,u.small]
    positivity

theorem variation (hC : 0 < C) :
    total (fun x => u.mass C (sin x)) (Icc (0:ℝ) π) = ENNReal.ofReal (2*u.mass C 1) := by
  have hm := u.increasing hC
  have e : 0 ≤ π/2 := by positivity
  have f : π/2 ≤ π := by linarith [pi_pos]
  have valid (x : ℝ) (a : 0 ≤ x) (b : x ≤ π) : sin x ∈ Icc (0:ℝ) 1 :=
    ⟨sin_nonneg_of_nonneg_of_le_pi a b,sin_le_one x⟩
  have l : MonotoneOn (fun x => u.mass C (sin x)) (Icc 0 (π/2)) := by
    intro x hx y hy hxy
    exact hm (valid x hx.1 (hx.2.trans f)) (valid y hy.1 (hy.2.trans f))
      (sin_le_sin_of_le_of_le_pi_div_two (by linarith [hx.1,pi_pos]) hy.2 hxy)
  have r : AntitoneOn (fun x => u.mass C (sin x)) (Icc (π/2) π) := by
    intro x hx y hy hxy
    apply hm (valid y (e.trans hy.1) hy.2) (valid x (e.trans hx.1) hx.2)
    rw [← Real.sin_pi_sub y,← Real.sin_pi_sub x]
    exact sin_le_sin_of_le_of_le_pi_div_two (by linarith [hy.2,pi_pos])
      (by linarith [hx.1]) (by linarith)
  simpa only [Real.sin_pi_div_two] using two_sides e f l r (by simp [mass]) (by simp [mass])

end Curve

namespace Rates

variable (w : Rates)

def meridian : Curve where
  A := 1+w.v^2-w.s^2
  D := 2/3*w.v*w.s+4/15*w.s^2
  E := w.s^2/5
  one := by linarith [w.speeds.2.2.2.1,w.speeds.2.2.2.2,
    pow_le_pow_left₀ w.nonneg (show w.s ≤ w.v by linarith [w.ordered,w.nonneg]) 2]
  nonneg := by linarith [w.speeds.2.1,sq_nonneg w.s]
  small := by linarith [w.speeds.2.2.2.1,w.speeds.2.2.1]
  pos := by positivity

def latitude : Curve where
  A := 1+w.v^2
  D := 2*w.v*w.s
  E := w.s^2
  one := by linarith [sq_nonneg w.v]
  nonneg := by linarith [w.speeds.2.1]
  small := by linarith [w.speeds.2.2.1]
  pos := sq_nonneg _

theorem peaks : w.meridian.coeff 1 = w.target ∧ w.latitude.coeff 1 = w.reverse := by
  rw [w.exact_form.1]
  constructor <;> simp only [Curve.coeff,meridian,latitude,reverse] <;> ring

end Rates

end SymmetryOrder.Rate.Shape.Sharp
