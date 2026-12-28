import SymmetryOrder.Reaction.Exchange

noncomputable section

open Real Set Topology Filter
open scoped ContDiff

namespace SymmetryOrder.Reaction.Release

open Intrinsic.Delay

/-!
# Smooth solutions with a nonzero quantum source and a changing spin
-/

def omega (b t : ℝ) := scale b t^3 * V (field b t)
def angle (b t : ℝ) := ∫ u in (0:ℝ)..t, omega b u
def spin (b t : ℝ) := circle (√3/2) (1/2) (angle b t)

theorem regular_power (b : ℝ) : ContDiff ℝ ∞ (fun t => V (field b t)) := by
  simp only [V_eq]
  have h := regular_rate b
  unfold rate at h
  have s := regular_L b 2
  fun_prop

theorem smooth (b : ℝ) : ContDiff ℝ ∞ (omega b) :=
  ((regular_scale b).pow 3).mul (regular_power b)

theorem dangle (b t : ℝ) : HasDerivAt (angle b) (omega b t) t := by
  have h := (smooth b).continuous
  exact intervalIntegral.integral_hasDerivAt_right (h.intervalIntegrable 0 t)
    (h.stronglyMeasurableAtFilter _ _) h.continuousAt

theorem phase_smooth (b : ℝ) : ContDiff ℝ ∞ (angle b) := by
  rw [contDiff_infty_iff_deriv,show deriv (angle b) = omega b from
    funext fun t => (dangle b t).deriv]
  exact ⟨fun t => (dangle b t).differentiableAt,smooth b⟩

theorem pure (b t : ℝ) : norm2 (spin b t) = 1 := by
  rw [spin,spin_size]
  norm_num [div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]

theorem weight (b t : ℝ) : level (spin b t) = 1 := by
  norm_num [level,spin,circle]

theorem generator_axis (a x : ℝ) :
    (generator a x).v = (0,0,a^3*(V x/2)) := by
  simp [generator,drive,axis,Cell.scaled]

theorem coupled (b : ℝ) :
    Closed (scale b) (rate b) (field b) (speed b) (spin b) where
  size := (solves b).positive
  state t := (pure b t).le
  geometry := d_scale b
  scalar := d_field b
  constraint t := by rw [e,mean,weight,one_mul]; exact (solves b).constraint t
  space t := by rw [p,mean,weight,one_mul]; exact (solves b).spatial t
  force t := by rw [weight,one_mul]; exact (solves b).scalar t
  spin t := by
    rw [generator_axis]
    exact precess _ _ (by convert dangle b t using 1; unfold omega; ring)

theorem active (b t : ℝ) :
    36 ≤ (drive (field b t)).mean (spin b t) ∧
    0 < (drive (field b t)).dispersion (spin b t) ∧
    deriv (spin b) t ≠ 0 ∧
    3*(rate b t)^2 ≠ (speed b t)^2/2 := by
  have q := coupled b
  have a := q.size t
  have u : 0 < V (field b t) := lt_of_lt_of_le (by norm_num) (lower _)
  refine ⟨?_,?_,?_,essential q t⟩
  · rw [mean,weight,one_mul]
    exact lower _
  · rw [drive,spin,spin_noise]
    exact mul_pos (by positivity) (by norm_num)
  · rw [(q.spin t).deriv,generator_axis,spin]
    exact spin_changes (by positivity) (by positivity) _ _

theorem direct (x : ℝ) :
    (drive x).mean (0,0,1) - (drive x).mean (0,0,-1) = V x := by
  simp [mean,level]
  ring

end SymmetryOrder.Reaction.Release
