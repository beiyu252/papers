import SymmetryOrder.Intrinsic.BallWork
import Mathlib.Analysis.SpecialFunctions.Sqrt

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Star

open Spherical

/-!
# A regular constant-density star

The parameter c is 2GM/R³. We use the subfamily 0 < cR² ≤ 3/4,
for which the dominant energy bound holds throughout. The lapse
and the radial derivative of areal radius are dimensionless.
-/

structure Body where
  c : ℝ
  R : ℝ
  positive : 0 < c
  radius : 0 < R
  compactness : c*R^2 ≤ 3/4

namespace Body

variable (B : Body)

def m := B.c*B.R^3/2
def inner (r : ℝ) := √(1-B.c*r^2)
def s := B.inner B.R
def lapse (r : ℝ) := (3*B.s-B.inner r)/2
def outer (r : ℝ) := √(1-2*B.m/r)
def mass (G : ℝ) := B.m/G
def accel (r : ℝ) := B.c*r/(3*B.s-B.inner r)
def pull (r : ℝ) := B.m/(r^2*B.outer r)

theorem mpos : 0 < B.m := by
  have p := B.positive
  have r := B.radius
  unfold m
  positivity

theorem inside {r : ℝ} (h : r ∈ Icc 0 B.R) :
    1/2 ≤ B.s ∧ B.s ≤ B.inner r ∧ B.inner r ≤ 1 ∧
    B.inner r^2 = 1-B.c*r^2 ∧ 0 < 3*B.s-B.inner r := by
  have p := B.positive
  have a : 1/2 ≤ B.s := Real.le_sqrt_of_sq_le (by linarith [B.compactness])
  have l := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h.1 h.2 2) p.le
  have b : B.s ≤ B.inner r := sqrt_le_sqrt (by linarith)
  have e := sq_sqrt (show 0 ≤ 1-B.c*r^2 by linarith [B.compactness])
  have u : B.inner r ≤ 1 := sqrt_le_iff.mpr
    ⟨by norm_num,by nlinarith only [mul_nonneg p.le (sq_nonneg r)]⟩
  exact ⟨a,b,u,e,by linarith⟩

theorem surface : B.outer B.R = B.s ∧ B.lapse B.R = B.s ∧ B.accel B.R = B.pull B.R := by
  have hr := B.radius
  have h : 0 < B.s := by linarith [(B.inside (right_mem_Icc.mpr hr.le)).1]
  have e : B.outer B.R = B.s := by
    rw [outer,m,s,inner]
    congr 1
    field_simp
  refine ⟨e,?_,?_⟩
  · rw [lapse,s]; ring
  rw [accel,pull,e,m,show B.inner B.R = B.s from rfl,
    show 3*B.s-B.s=2*B.s by ring]
  field_simp

theorem outside {r : ℝ} (h : B.R ≤ r) :
    0 < r ∧ 1/2 ≤ B.outer r ∧ B.outer r ≤ 1 ∧ B.outer r^2 = 1-2*B.m/r := by
  have p := B.radius.trans_le h
  have a := B.mpos
  have e : 2*B.m/r ≤ B.c*B.R^2 := by
    rw [div_le_iff₀ p,m]
    nlinarith only [mul_le_mul_of_nonneg_left h (mul_nonneg B.positive.le (sq_nonneg B.R))]
  have u : 0 ≤ 1-2*B.m/r := by linarith [B.compactness]
  exact ⟨p,Real.le_sqrt_of_sq_le (by linarith [B.compactness]),
    sqrt_le_iff.mpr ⟨by norm_num,by linarith [show 0 < 2*B.m/r by positivity]⟩,sq_sqrt u⟩

end Body
end SymmetryOrder.Intrinsic.Star
