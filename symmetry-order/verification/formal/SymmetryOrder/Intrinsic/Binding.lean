import SymmetryOrder.Intrinsic.StarField
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Real Set MeasureTheory
open scoped Interval

namespace SymmetryOrder.Intrinsic.Star.Body

/-!
# The proper-volume excess already occurs inside the surface

The observed mass M is fixed geometrically at every exterior sphere.
Any nonnegative exterior extension of the homogeneous local standard
overcounts it. This obstruction does not depend on an exterior tail.
-/

variable (B : Body)

def radial (G r : ℝ) := 3*B.c*r^2/(2*G*B.inner r)
def shellMass (G r : ℝ) := 3*B.c*r^2/(2*G)
def core (G : ℝ) := ∫ r in (0:ℝ)..B.R, B.radial G r
def model (G r : ℝ) := (3*B.c/(2*G)) * (r^2 + B.c/2*r^4)

variable {G k : ℝ} (hg : 0 < G)
include hg

theorem readout {r : ℝ} (hr : r ∈ Ioc 0 B.R) (hk : 0 ≤ k) (c : ℝ) :
    let j := B.insideJet r c
    (4*π*r^2/B.inner r) * density G k (gauss j.spatial j.speeds) = B.radial G r := by
  obtain ⟨p,d,_,_,_⟩ := B.inside ⟨hr.1.le,hr.2⟩
  have q : 0 < B.inner r := by linarith
  have v := B.positive
  dsimp only
  rw [(B.interior hr c).2,isotropic_mass hk,abs_of_pos (by positivity : 0 < 3*B.c),radial]
  field_simp
  ring

theorem comparison {r : ℝ} (hr : r ∈ Icc 0 B.R) :
    B.model G r ≤ B.radial G r := by
  obtain ⟨a,d,u,e,_⟩ := B.inside hr
  have q : 0 < B.inner r := by linarith
  have v := B.positive
  have b : 1+B.c*r^2/2 ≤ 1/B.inner r := by
    rw [le_div_iff₀ q]
    have z := mul_nonneg (sq_nonneg (1-B.inner r)) (show 0 ≤ 2+B.inner r by positivity)
    linarith only [z,congrArg (fun x => x*B.inner r) e]
  have g := mul_le_mul_of_nonneg_left b (show 0 ≤ 3*B.c*r^2/(2*G) by positivity)
  unfold model radial
  convert g using 1 <;> ring

theorem continuous : ContinuousOn (B.radial G) (Icc 0 B.R) := by
  unfold radial
  refine ContinuousOn.div (by fun_prop) (by unfold inner; fun_prop) ?_
  intro r hr
  obtain ⟨a,d,_,_,_⟩ := B.inside hr
  have q : 0 < B.inner r := by linarith
  exact (mul_pos (by positivity : 0 < 2*G) q).ne'

theorem weighted :
    (∫ r in (0:ℝ)..B.R, B.inner r * B.radial G r) = B.mass G := by
  have e : EqOn (fun r => B.inner r * B.radial G r) (B.shellMass G) (uIcc 0 B.R) := by
    rw [uIcc_of_le B.radius.le]
    intro r hr
    obtain ⟨a,d,_,_,_⟩ := B.inside hr
    have q : 0 < B.inner r := by linarith
    change B.inner r * B.radial G r = B.shellMass G r
    rw [radial,shellMass]
    field_simp
  rw [intervalIntegral.integral_congr e]
  unfold shellMass mass m
  rw [intervalIntegral.integral_div,intervalIntegral.integral_const_mul,integral_pow]
  norm_num
  ring

theorem bound :
    (1+3*(B.c*B.R^2)/10)*B.mass G ≤ B.core G := by
  have j := B.radius.le
  have c : Continuous (B.model G) := by unfold model; fun_prop
  have d := B.continuous hg
  have e : (∫ r in (0:ℝ)..B.R, B.model G r) = (1+3*(B.c*B.R^2)/10)*B.mass G := by
    unfold model mass m
    rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_add
      (Continuous.intervalIntegrable (by fun_prop) _ _)
      (Continuous.intervalIntegrable (by fun_prop) _ _),
      intervalIntegral.integral_const_mul,integral_pow,integral_pow]
    norm_num
    ring
  rw [← e,core]
  exact intervalIntegral.integral_mono_on j (c.intervalIntegrable _ _)
    (d.intervalIntegrable_of_Icc j) fun _ hr => B.comparison hg hr

theorem overcounts {z : ℝ} (h : B.core G ≤ z) : B.mass G < z := by
  have q : 0 < B.c * B.R^2 := mul_pos B.positive (sq_pos_of_pos B.radius)
  have p : 0 < B.mass G := div_pos B.mpos hg
  exact lt_of_lt_of_le (lt_mul_of_one_lt_left p (by linarith)) ((B.bound hg).trans h)

end SymmetryOrder.Intrinsic.Star.Body
