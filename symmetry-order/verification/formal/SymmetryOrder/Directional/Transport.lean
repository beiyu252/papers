import SymmetryOrder.Directional.Einstein
import SymmetryOrder.Directional.HopfSweep
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Berger

open Hopf

open scoped Interval

/-!
# A shear source in an anisotropic closed vacuum universe

The signed mixed sectional curvature is propagated first. Absolute
values and the sweep factor are applied at the end. This order
also covers crossings through zero.
-/

def mixed (a b U V : ℝ → ℝ) (s : ℝ) := psi (Y a b s) (U s) (V s)

def contrast (a b U V : ℝ → ℝ) (Λ s : ℝ) :=
  a s^3 * (mixed a b U V s - Λ/3)

def source (a b U V N : ℝ → ℝ) (s : ℝ) :=
  3*N s*a s^3*(Y a b s)^2*(V s-U s)

theorem off_shell (x y U V Λ : ℝ) :
    2*y*(V-2*U)*y + dU x y U V Λ * V + U * dV y U V Λ =
      U*(Λ-3*psi y U V) + 3*(V-U)*y^2 - V*residual x y U V Λ := by
  unfold residual dU dV psi
  ring

variable {a b U V N : ℝ → ℝ} {Λ s t : ℝ}

theorem rate (h : At a b U V (N s) Λ s) :
    HasDerivAt (mixed a b U V)
      (N s*(U s*(Λ-3*mixed a b U V s)+3*(V s-U s)*Y a b s^2)) s := by
  have e := off_shell (1/a s) (Y a b s) (U s) (V s) Λ
  rw [h.constraint,mul_zero,sub_zero] at e
  convert (h.dy.fun_pow 2).fun_add (h.hu.fun_mul h.hv) using 1
  unfold mixed
  norm_num at e ⊢
  linear_combination -N s * e

theorem flux (h : At a b U V (N s) Λ s) :
    HasDerivAt (contrast a b U V Λ) (source a b U V N s) s := by
  convert (h.ha.fun_pow 3).fun_mul ((rate h).sub_const (Λ/3)) using 1
  norm_num [source]
  ring

theorem integrate (h : ∀ r ∈ [[s,t]], At a b U V (N r) Λ r)
    (hn : ContinuousOn N [[s,t]]) :
    contrast a b U V Λ t = contrast a b U V Λ s +
      ∫ z in s..t, source a b U V N z := by
  have hc : ContinuousOn (source a b U V N) [[s,t]] := by
    intro r hr
    have j := h r hr
    exact ((((continuousWithinAt_const.mul (hn r hr)).mul
      (j.ha.continuousAt.continuousWithinAt.pow 3)).mul
      (j.dy.continuousAt.continuousWithinAt.pow 2)).mul
      (j.hv.continuousAt.continuousWithinAt.sub j.hu.continuousAt.continuousWithinAt))
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun r hr => flux (h r hr)) hc.intervalIntegrable]
  ring

theorem forecast (G : ℝ) (h : ∀ r ∈ [[s,t]], At a b U V (N r) Λ r)
    (hn : ContinuousOn N [[s,t]]) :
    energy G (a t) (b t) (U t) (V t) =
      peak (a t) (b t)^3 / G *
      |Λ/3 + (contrast a b U V Λ s + ∫ z in s..t, source a b U V N z)/a t^3| := by
  rw [← integrate h hn,contrast,mul_div_cancel_left₀ _ (pow_ne_zero _
    (h t right_mem_uIcc).horizontal.ne'),show Λ/3+(mixed a b U V t-Λ/3)=mixed a b U V t by ring]
  rfl

end SymmetryOrder.Directional.Berger
