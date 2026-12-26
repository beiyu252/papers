import SymmetryOrder.Rate.Compression

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# A round slice with two independent instantaneous rates

The physical radius is external. The scalar speed and the shear
coefficient are dimensionless. Both orientations occur in the same
Einstein solution. No equality between the two speeds is needed.
-/

open Lens

structure Rates where
  v : ℝ
  s : ℝ
  nonneg : 0 ≤ s
  ordered : 2*s ≤ v
  small : v ≤ 1/100

namespace Rates

variable (w : Rates)

def base := 1+(w.v+w.s)*(w.v-2*w.s)
def linear := w.v*w.s+4*w.s^2
def quartic := 2*w.s^2
def target := w.base + w.linear/3 - w.quartic/5
def reverse := 1+(w.v-w.s)^2

def p := (w.linear/3 - w.quartic/5)/w.target
def q := w.quartic / 5 / w.target

theorem speeds : 0 ≤ w.v ∧ 0 ≤ w.v*w.s ∧ w.v*w.s ≤ 1/10000 ∧
    2*w.s^2 ≤ w.v*w.s ∧ w.v^2 ≤ 1/10000 := by
  have v : 0 ≤ w.v := by linarith [w.ordered,w.nonneg]
  have h := mul_le_mul_of_nonneg_right w.ordered w.nonneg
  have k := mul_le_mul_of_nonneg_left (show w.s ≤ w.v by linarith [w.ordered,w.nonneg]) v
  have u : w.v^2 ≤ 1/10000 := by nlinarith [w.small]
  exact ⟨v,mul_nonneg v w.nonneg,by nlinarith,by nlinarith,u⟩

theorem constants : 1 ≤ w.base ∧ w.base ≤ 3/2 ∧ 0 ≤ w.quartic ∧
    0 ≤ w.linear ∧ w.linear ≤ 3*(w.v*w.s) ∧ 2*w.quartic ≤ w.linear := by
  obtain ⟨a,b,c,d,e⟩ := w.speeds
  have k := mul_nonneg (add_nonneg a w.nonneg) (sub_nonneg.mpr w.ordered)
  unfold base quartic linear
  refine ⟨by linarith,?_,by positivity,by positivity,by linarith,by linarith⟩
  nlinarith [sq_nonneg w.s]

theorem sizes : 1 ≤ w.target ∧ w.target ≤ 2 := by
  obtain ⟨a,b,c,_,d,e⟩ := w.constants
  unfold target
  constructor <;> linarith [w.speeds.2.2.1]

theorem exact_form :
    w.target = 1+w.v^2-2/3*w.v*w.s-16/15*w.s^2 ∧
    w.target - w.reverse = 4/3*w.v*w.s-31/15*w.s^2 := by
  unfold target base reverse linear quartic
  constructor <;> ring

theorem sign_gap : 3/5*w.s^2 ≤ w.target - w.reverse := by
  rw [w.exact_form.2]
  linarith [w.speeds.2.2.2.1]

theorem coeff : 0 ≤ w.q ∧ w.q ≤ w.p ∧ w.p ≤ 1/1000 ∧ w.target*w.p ≤ w.v*w.s := by
  have l : 0 < w.target := by linarith [w.sizes.1]
  obtain ⟨_,_,c,_,d,e⟩ := w.constants
  unfold p q
  rw [mul_div_cancel₀ _ l.ne']
  refine ⟨by positivity,div_le_div_of_nonneg_right (by linarith) l.le,?_,by linarith⟩
  apply (div_le_iff₀ l).2
  linarith [w.speeds.2.2.1,w.sizes.1]

def angular (k z : ℝ) := w.v+k*w.s*(1-z)
def curvature (k : ℝ) (b : Frame) :=
  1+w.angular k (b.x^2) * (w.angular k (b.x^2)-3*k*w.s*(b.u^2+b.v^2))

theorem negative (b : Frame) : w.reverse ≤ w.curvature (-1) b := by
  have u := w.nonneg
  have h : 0 ≤ w.v-w.s := by linarith [w.ordered]
  have r : w.v-w.s ≤ w.angular (-1) (b.x^2) := by
    unfold angular
    nlinarith [mul_nonneg u (sq_nonneg b.x)]
  unfold reverse curvature
  rw [pow_two]
  apply add_le_add le_rfl
  apply mul_le_mul r _ h (h.trans r)
  nlinarith [mul_nonneg u (add_nonneg (sq_nonneg b.u) (sq_nonneg b.v))]

end Rates

end SymmetryOrder.Rate.Shape.Sharp
