import SymmetryOrder.Kasner.Frame
import SymmetryOrder.Kasner.Exponents
import SymmetryOrder.Directional.VacuumMeter

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner

/-!
# Ricci-flat metrics with nonzero curvature on the torus

The proper time is positive. A coordinate of period 2π has metric
coefficient (scale e t)^2. No source and no cosmological term appear.
-/

open Directional.Berger
open Index

def scale (e t : ℝ) := t^e
def rate (e t : ℝ) := e/t

theorem dscale (e : ℝ) {t : ℝ} (ht : 0 < t) :
    0 < scale e t ∧ HasDerivAt (scale e) (rate e t * scale e t) t := by
  refine ⟨rpow_pos_of_pos ht _,?_⟩
  unfold rate scale
  have h := Real.hasDerivAt_rpow_const (p := e) (Or.inl ht.ne')
  rw [rpow_sub ht,rpow_one,← mul_div_assoc] at h
  rw [div_mul_eq_mul_div]
  exact h

theorem drate (e : ℝ) {t : ℝ} (ht : 0 < t) :
    HasDerivAt (rate e) (-e/t^2) t := by
  simpa [rate] using (hasDerivAt_const t e).div (hasDerivAt_id' t) ht.ne'

namespace Powers

def ric (P : Powers) (t : ℝ) :=
  Frame.tensor (rate P.p t) (rate P.q t) (rate P.r t)
    (deriv (rate P.p) t) (deriv (rate P.q) t) (deriv (rate P.r) t)

variable (P : Powers) {t : ℝ}

theorem vacuum (ht : 0 < t) : P.ric t = 0 := by
  rw [ric,(drate _ ht).deriv,(drate _ ht).deriv,(drate _ ht).deriv,Frame.contract]
  have e : rate P.p t + rate P.q t + rate P.r t = 1/t := by
    unfold rate
    rw [← add_div,← add_div,P.trace]
  have f : -P.p/t^2 + -P.q/t^2 + -P.r/t^2 + rate P.p t^2 +
      rate P.q t^2 + rate P.r t^2 = 0 := by
    unfold rate
    field_simp
    linarith only [P.trace,P.squares]
  have g (z : ℝ) : -z/t^2 + 1/t * rate z t = 0 := by
    unfold rate
    field_simp
    ring
  rw [e,f,g,g,g,neg_zero]
  funext a b
  cases a <;> cases b <;> rfl

theorem curved (ht : 0 < t) :
    Frame.R (rate P.p t) (rate P.q t) (rate P.r t)
      (deriv (rate P.p) t) (deriv (rate P.q) t) (deriv (rate P.r) t) X Y Y X < 0 := by
  have eq := Frame.sections (rate P.p t) (rate P.q t) (rate P.r t)
    (deriv (rate P.p) t) (deriv (rate P.q) t) (deriv (rate P.r) t) 0
  simp only [zero_mul,add_zero,zero_pow (by decide : 2 ≠ 0)] at eq
  rw [eq]
  exact mul_neg_of_neg_of_pos (div_neg_of_neg_of_pos P.neg ht) (div_pos P.pos ht)

def sizes (t : ℝ) := (scale P.p t,scale P.q t,scale P.r t)

theorem volume (ht : 0 < t) : scale P.p t * scale P.q t * scale P.r t = t := by
  unfold scale
  rw [← rpow_add ht,← rpow_add ht,P.trace,rpow_one]

theorem unit : P.sizes 1 = (1,1,1) := by simp [sizes,scale]

end Powers

end SymmetryOrder.Kasner
