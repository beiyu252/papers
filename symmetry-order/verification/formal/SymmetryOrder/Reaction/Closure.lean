import SymmetryOrder.Reaction.Coast

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Reaction.Closed.Orbit

open Intrinsic

/-!
# Eliminating the longitudinal state between information and geometry

A measurement of the spin norm is needed for an arbitrary mixed
preparation. The information receiver does not take the elapsed
phase, the velocity or the stress as an argument.
-/

variable {J : Set ℝ} (F : Orbit J) {G k s t : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k)

def mass (G k : ℝ) := Homogeneous.total G k V 1 F.scale F.speed

def ratio (s : ℝ) (hs : s ∈ J) (a l b : ℝ) :=
  V*(3+√(norm2 (F.spin s)-2*F.index s hs a l b))

theorem factor (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    F.ratio s hs a l b = 3*V*(1+(F.speed t)^2) := by
  rw [ratio,F.longitudinal hs ht]
  ring

include g hk

theorem directional (ht : t ∈ J) :
    F.mass G k t = 3*V*F.scale t*(1+(F.speed t)^2) := by
  rw [mass,Homogeneous.identity hk (F.positive t ht),g,div_one,abs_of_pos (by positivity)]

theorem from_information (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    F.mass G k t = F.ratio s hs a l b * F.scale t := by
  rw [F.directional g hk ht,F.factor hs ht]
  ring

theorem strict (ht : t ∈ J) :
    0 < F.mass G k t ∧ F.mass G k t = (K (F.scale t)).mean (F.spin t) := by
  have p := F.positive _ ht
  have q := vol
  rw [F.directional g hk ht]
  refine ⟨by positivity,?_⟩
  simp only [K,axis,Meter.mean,inner3,zero_mul,zero_add,F.sign ht]
  ring

theorem change (hs : s ∈ J) (ht : t ∈ J) :
    F.mass G k t / F.mass G k s = F.scale t / F.scale s := by
  rw [F.from_information g hk hs ht 0 1 0,F.from_information g hk hs hs 0 1 0,
    F.factor hs ht]
  have m := vol
  exact mul_div_mul_left _ _ (by positivity)

theorem inverse (ht : t ∈ J) (a l b : ℝ) :
    F.index t ht a l b =
      (norm2 (F.spin t) - (F.mass G k t / (V*F.scale t) - 3)^2)/2 := by
  have p := F.positive t ht
  have v := vol
  rw [F.directional g hk ht,show 3*V*F.scale t*(1+(F.speed t)^2)/(V*F.scale t) - 3 =
    3*(F.speed t)^2 by field_simp; ring]
  linarith [F.source_test ht a l b]

theorem exactly (hs : s ∈ J) (ht : t ∈ J) (a l b d u w : ℝ) :
    F.index s hs a l b = F.index t ht d u w ↔
      F.mass G k s/F.scale s = F.mass G k t/F.scale t := by
  constructor
  · intro so
    rw [F.from_information g hk hs hs a l b,F.from_information g hk ht ht d u w,
      ratio,ratio,so,F.size hs ht,mul_div_cancel_right₀ _ (F.positive _ hs).ne',
      mul_div_cancel_right₀ _ (F.positive _ ht).ne']
  intro e
  rw [F.inverse g hk hs,F.inverse g hk ht,F.size hs ht,
    mul_comm V,← div_div, mul_comm V,← div_div,e]

theorem static (hs : s ∈ J) (ht : t ∈ J) (h : F.speed s = 0) :
    F.mass G k t = F.mass G k s ∧ F.mass G k t = 3*V*F.scale s := by
  rw [F.directional g hk hs,F.directional g hk ht,← F.coasts hs ht,F.affine hs ht,h]
  simp

theorem work (ht : t ∈ J) :
    HasDerivAt (Homogeneous.volume V F.scale) (3*V*F.scale t^2*F.speed t) t ∧
    HasDerivAt (F.mass G k)
      (-(stress (F.scale t)).mean (F.spin t)*(3*V*F.scale t^2*F.speed t)) t := by
  constructor
  · convert ((F.kinematics _ ht).pow 3).const_mul V using 1
    norm_num
    ring
  have e : F.mass G k =ᶠ[𝓝 t] (fun x => F.ratio t ht 0 1 0 * F.scale x) := by
    filter_upwards [F.region.mem_nhds ht] with y hy
    exact F.from_information g hk ht hy 0 1 0
  apply HasDerivAt.congr_of_eventuallyEq _ e
  convert (F.kinematics _ ht).const_mul (F.ratio t ht 0 1 0) using 1
  rw [F.factor ht ht]
  have p := F.positive _ ht
  simp only [stress,axis,Meter.mean,inner3,zero_mul,zero_add,F.sign ht]
  field_simp
  ring

end SymmetryOrder.Reaction.Closed.Orbit
