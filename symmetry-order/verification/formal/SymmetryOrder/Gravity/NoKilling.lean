import SymmetryOrder.Gravity.Meridian
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Closed.World.KillingEntries

/-!
# The closed counterexample admits no everywhere timelike Killing field

Use only three components of the Killing system. At t = 0, ∂χ F is
constant in χ. By equality of the mixed partials, differentiating the
tχ equation in t and the tt equation in χ gives a second constant.
Differentiating the latter in χ forces cos χ · F(0, χ) = 0.
-/

open Real Chart
variable {W : World} {F L : Component} (h : W.KillingEntries F L)
include h

lemma spatial_d {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) :
    HasDerivAt (fun y => F (0,y)) (space F 0 x) x :=
  space_deriv ((h.smooth 0 x hx).differentiableAt (by norm_num))

lemma mixed_d {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) :
    HasDerivAt (fun s => space F s x)
      (-(W.δ/W.a)*(-sin x)*F (0,x) + (-(W.δ/W.a)*cos x)*space F 0 x) 0 := by
  have hc := h.smooth 0 x hx
  have hl := mixed_left hc
  have hr := mixed_right hc
  have he := (((hasDerivAt_cos x).const_mul (-(W.δ/W.a))).mul (h.spatial_d hx))
  have hp : (fun y => time F 0 y) =ᶠ[𝓝 x] (fun y => -(W.δ/W.a)*cos y*F (0,y)) :=
    (isOpen_Ioo.eventually_mem hx).mono (fun _ hy => h.initial_time hy)
  have hh := (hr.congr_of_eventuallyEq hp.symm).unique he
  have hs := hc.isSymmSndFDerivAt (by simp)
  exact hl.congr_deriv ((hs (1,0) (0,1)).trans hh)

lemma compatibility {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) :
    HasDerivAt (fun s => W.lapse s x ^ 2 * space F s x)
      (W.δ/W.a*(cos x*space F 0 x + sin x*F (0,x))) 0 := by
  refine (((W.initial_rate x).pow 2).mul (h.mixed_d hx)).congr_deriv ?_
  simp only [Nat.cast_ofNat,Nat.reduceSub,Pi.pow_apply,lapse_zero]
  ring

lemma second_const {x y : ℝ} (hx : x ∈ Ioo (0:ℝ) π) (hy : y ∈ Ioo (0:ℝ) π) :
    cos x*space F 0 x + sin x*F (0,x) =
      cos y*space F 0 y + sin y*F (0,y) := by
  have he := funext (fun t => h.separation t hx hy)
  have hd := h.compatibility hx
  rw [he] at hd
  exact mul_left_cancel₀ (div_pos W.positive W.size).ne' (hd.unique (h.compatibility hy))

theorem obstruction {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) : cos x * F (0,x) = 0 := by
  let C := cos x*space F 0 x + sin x*F (0,x)
  have he : (fun _ => C) =ᶠ[𝓝 x] (fun y => cos y*space F 0 x + sin y*F (0,y)) := by
    filter_upwards [isOpen_Ioo.eventually_mem hx] with y hy
    have h' := h.second_const hx hy
    rw [h.initial_space hy hx] at h'
    exact h'
  have hd := ((hasDerivAt_cos x).mul_const (space F 0 x)).add
    ((hasDerivAt_sin x).mul (h.spatial_d hx))
  have hl := (hd.congr_of_eventuallyEq he).unique (hasDerivAt_const x C)
  linarith

/-- U, V are the two angular components in an orthonormal frame. -/
theorem not_timelike (U V : Component) :
    ¬ ∀ t x, x ∈ Ioo (0:ℝ) π →
      W.gtt t x * F (t,x)^2 + W.a^2*L (t,x)^2 + U (t,x)^2 + V (t,x)^2 < 0 := by
  intro htime
  have hx : π/3 ∈ Ioo (0:ℝ) π := ⟨by positivity, by linarith [pi_pos]⟩
  have hz := (mul_eq_zero.mp (h.obstruction hx)).resolve_left (by rw [cos_pi_div_three]; norm_num)
  have hn := htime 0 _ hx
  rw [hz] at hn
  exact (not_lt_of_ge (by rw [zero_pow (by decide : (2:ℕ) ≠ 0),mul_zero]; positivity)) hn

end Radial.Closed.World.KillingEntries

end SymmetryOrder

end
