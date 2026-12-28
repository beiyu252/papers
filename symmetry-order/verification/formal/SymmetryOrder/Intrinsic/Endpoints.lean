import SymmetryOrder.Intrinsic.Band

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Torus.Closure

open Kasner
open Rate

/-!
# Verification of the gain and mass models up to both ends
-/

def field (x t : ℝ) := diagonal (rate (first x) t) (rate (second x) t) (rate (third x) t)

theorem volume (x : ℝ) {t : ℝ} (ht : 0 < t) :
    scale (first x) t * scale (second x) t * scale (third x) t = t := by
  unfold scale
  rw [← rpow_add ht,← rpow_add ht,(powers x).1,rpow_one]

theorem signals (x t : ℝ) :
    trace3 (gauss 0 (field x t)) = 0 ∧ spread (gauss 0 (field x t)) = strength x / t^4 := by
  obtain ⟨a,b⟩ := powers x
  let p := first x
  let q := second x
  let r := third x
  change p + q + r = 1 at a
  change p^2 + q^2 + r^2 = 1 at b
  have h : p*q+q*r+r*p = 0 := by nlinarith only [a,b]
  have j : (q*r-r*p)^2+(r*p-p*q)^2+(p*q-q*r)^2 = -6*(p*q*r) := by
    linear_combination 2*(p*q+q*r+r*p)*h-6*p*q*r*a
  rw [field,principal,product]
  dsimp only [p,q,r] at h j
  simp only [rate,Pi.zero_apply,zero_add,div_mul_div_comm,← pow_two,trace3,
    Directional.Axes.p0,Directional.Axes.p1,Directional.Axes.p2,pairwise,
    ← sub_div,div_pow,← add_div,zero_pow (by decide : 2 ≠ 0),add_zero,mul_zero,j]
  constructor
  · rw [show second x*third x+third x*first x+first x*second x = 0 by linarith only [h],zero_div]
  ring

theorem meter (G k x t : ℝ) :
    amount G k ((2*π)^3*t) 0 (field x t) = mass G k t (strength x) := by
  rw [amount,density,charge,response,(signals x t).1,(signals x t).2,abs_zero,add_zero,mass]
  by_cases h : G = 0
  · simp [h]
  field_simp
  ring

theorem input {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)
    {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i) {x : ℝ}
    (s : ℝ) :
    sym P (field x s) (counter 0 0) / i = ratio s (strength x) := by
  have h := (Intrinsic.sum P 0 0).symm.trans (law 0 0)
  rw [(predictions P 0 (field x s) 0).1,h,(signals x s).1,(signals x s).2,zero_add,
    zero_pow (by decide : 2 ≠ 0),zero_add,ratio]
  field_simp

end SymmetryOrder.Intrinsic.Torus.Closure
