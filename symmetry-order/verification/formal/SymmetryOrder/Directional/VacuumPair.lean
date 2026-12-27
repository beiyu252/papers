import SymmetryOrder.Directional.Family

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Taub

open Berger Hopf

/-!
# Closed vacuum events with the same scalar information

The lapse is not identified between the events. All directional
rates were measured in the respective local proper times.
-/

def K (r R : ℝ) := principal R r (transverse r)
def E (G r : ℝ) := energy G 1 1 r (transverse r)

variable {r : ℝ} (hr : r ≠ 0)
include hr

theorem equal {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Rate.Experiment A) (R : ℝ) :
    Axes.theta (K r R) = Axes.theta (K (-1/r) R) ∧
    Axes.square (Axes.read (K r R)) = Axes.square (Axes.read (K (-1/r) R)) ∧
    Axes.S P (K r R) 0 = Axes.S P (K (-1/r) R) 0 ∧
    Axes.O P (K r R) 0 = Axes.O P (K (-1/r) R) 0 := by
  have a := readout r R
  have b := readout (-1/r) R
  rw [(pair hr).1,(pair hr).2,neg_sq] at b
  have he : Axes.square (Axes.read (K r R)) =
      Axes.square (Axes.read (K (-1/r) R)) := a.2.trans b.2.symm
  refine ⟨a.1.trans b.1.symm,he,?_⟩
  simp [Axes.formula,Axes.signal,Axes.dist,he]

theorem form (G : ℝ) : E G r = peak 1 1 ^ 3/(2*G)*(1+r^2) :=
  regular (initial (event hr))

theorem ratio (G : ℝ) : E G r = r^2 * E G (-1/r) := by
  have h : -1/r ≠ 0 := div_ne_zero (by norm_num) hr
  rw [form hr,form h,← mul_assoc,mul_comm (r^2),mul_assoc]
  congr 1
  field_simp
  ring

theorem energy_pos {G : ℝ} (hg : 0 < G) : 0 < E G r := by
  rw [form hr,peak]
  positivity

theorem axis {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Rate.Experiment A)
    {i : ℝ} (hi : 0 < i) (eq : P.I = i) (G : ℝ) :
    E G r = peak 1 1^3/(2*G) * (i/tap P 1 r (transverse r)) :=
  round P (initial (event hr)) hi eq

omit hr in
theorem unbounded {G : ℝ} (hg : 0 < G) (C : ℝ) :
    ∃ v : ℝ, v ≠ 0 ∧ Event (length v) (parameter v) v v (transverse v) ∧
      Event (length (-1/v)) (parameter (-1/v)) (-1/v) (-1/v) (transverse (-1/v)) ∧
      theta v = theta (-1/v) ∧ shear v = -shear (-1/v) ∧
      C * E G (-1/v) < E G v := by
  let v := |C|+1
  have hp : 0 < v := by unfold v; positivity
  have he : -1/v ≠ 0 := div_ne_zero (by norm_num) hp.ne'
  have hc : C < v^2 := by
    unfold v
    nlinarith [le_abs_self C,abs_nonneg C,sq_nonneg |C|]
  refine ⟨v,hp.ne',event hp.ne',event he,(pair hp.ne').1.symm,?_,?_⟩
  · rw [(pair hp.ne').2,neg_neg]
  rw [ratio hp.ne']
  exact mul_lt_mul_of_pos_right hc (energy_pos he hg)

end SymmetryOrder.Directional.Taub
