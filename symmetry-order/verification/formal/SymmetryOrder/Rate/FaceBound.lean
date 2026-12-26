import SymmetryOrder.Rate.PolarProfile

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Tangential Jacobian and pointwise comparison

The transverse eigenvalue of the induced metric is B. In the polar
direction it is a²/B. Writing the correction without 1/(1−x²) also
covers the two poles.
-/

open Lens

namespace Rates

variable (w : Rates)

def bend (z : ℝ) := w.remainder z * (w.B z+w.a z)
def correction (z : ℝ) := -w.bend z / w.B z
def faceJac (b : Frame) := √((w.a (b.x^2))^2+w.bend (b.x^2)*b.n^2)

theorem full (z : ℝ) : w.B z^2-(1-z)*w.bend z = w.a z^2 := by
  unfold bend
  linear_combination (w.B z+w.a z)*w.residual z

theorem gram (b : Frame) :
    let a := w.a (b.x^2)
    let B := w.B (b.x^2)
    let d := w.correction (b.x^2)
    (B+d*b.u^2)*(B+d*b.v^2)-(d*b.u*b.v)^2 = a^2 + w.bend (b.x^2)*b.n^2 ∧
    B^2*(B+d*(1-b.x^2)) = w.volumeJac (b.x^2)^2 := by
  dsimp only
  have g := (w.interval ⟨sq_nonneg b.x,b.bounds.1⟩).2.2.2.2.1
  have hb : 0 < w.B (b.x^2) := by linarith
  have e : w.B (b.x^2)*w.correction (b.x^2) = -w.bend (b.x^2) := by
    rw [correction,mul_div_cancel₀ _ hb.ne']
  constructor
  · linear_combination w.full (b.x^2) + (b.u^2+b.v^2)*e - w.bend (b.x^2)*b.unit
  · rw [volumeJac,mul_pow,sq_sqrt hb.le]
    linear_combination w.B (b.x^2)*w.full (b.x^2) + (w.B (b.x^2)*(1-b.x^2))*e

def gain (z : ℝ) := 3*w.s*(w.angular 1 z)

theorem response (b : Frame) :
    w.curvature 1 b = w.target*w.a (b.x^2) + w.gain (b.x^2)*b.n^2 := by
  rw [w.normal]
  have h : b.u^2+b.v^2 = 1-b.x^2-b.n^2 := by linarith [b.unit]
  unfold curvature gain angular base linear quartic
  rw [h]
  ring

theorem slope {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    0 ≤ w.gain z ∧ w.target*w.bend z ≤ 2*w.a z*w.gain z := by
  obtain ⟨_,_,ha,_,hB,u,e⟩ := w.interval hz
  obtain ⟨q,p,_,t⟩ := w.coeff
  have hp := q.trans p
  have l := w.sizes.1
  have s := w.nonneg
  have larger : 3*(w.v*w.s) ≤ w.gain z := by
    unfold gain angular
    nlinarith [mul_nonneg (sq_nonneg w.s) (sub_nonneg.mpr hz.2)]
  have gap : w.bend z ≤ w.p * (6*w.a z) :=
    mul_le_mul e (by linarith) (by linarith) hp
  refine ⟨le_trans (by linarith [w.speeds.2.1]) larger,?_⟩
  calc
    _ ≤ w.target*(w.p*(6*w.a z)) := mul_le_mul_of_nonneg_left gap (by linarith)
    _ = 2*w.a z*(3*(w.target*w.p)) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith) (by linarith)

theorem compare (b : Frame) :
    w.target*w.faceJac b ≤ w.curvature 1 b := by
  have hz := And.intro (sq_nonneg b.x) b.bounds.1
  obtain ⟨h,le⟩ := w.slope hz
  have ha := (w.interval hz).2.2.1
  have ht : 0 < w.target := by linarith [w.sizes.1]
  have hp : 0 ≤ w.a (b.x^2) := by linarith
  rw [w.response,faceJac,← le_div_iff₀' ht,Real.sqrt_le_iff]
  refine ⟨by positivity,?_⟩
  rw [div_pow,le_div_iff₀ (by positivity)]
  have t := mul_le_mul_of_nonneg_right le (mul_nonneg ht.le (sq_nonneg b.n))
  nlinarith only [t,sq_nonneg (w.gain (b.x^2)*b.n^2)]

theorem floor_one (b : Frame) : 1 ≤ w.curvature 1 b := by
  rw [w.response,w.normal]
  obtain ⟨m,_,r,_,_,t⟩ := w.constants
  have h := b.bounds.1
  have e := (w.slope ⟨sq_nonneg b.x,h⟩).1
  have c : 0 ≤ w.linear - w.quartic*b.x^2 := by nlinarith
  nlinarith only [m,mul_nonneg c (sq_nonneg b.x),mul_nonneg e (sq_nonneg b.n)]

end Rates

end SymmetryOrder.Rate.Shape.Sharp
