import GraphLength

/-!
# No positive slice-independent integral of the sectionals alone here

A rule depending only on the projected sectional tensor returns
zero on this product or gives distinct totals on the two leaves.
For the measured work the discrepancy is between 1/16 and 1/8.
A different observable using a supplied timelike reference is also
computed, so the result does not prohibit conserved currents.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force Directional.Axes MeasureTheory
namespace Tilt

def integral (s : ℝ) (W : Six ℝ → ℝ) :=
  ∫ x in (0:ℝ)..2*π, 4*π*rod s x*W (patch s x).J

theorem factor (s : ℝ) (W : Six ℝ → ℝ) :
    integral s W = (4*π*W spatialOperator)*period s := by
  simp only [integral,period,gauss,fixed]
  simp_rw [mul_right_comm (4*π) _ (W spatialOperator)]
  exact intervalIntegral.integral_const_mul _ _

theorem obstruction (W : Six ℝ → ℝ) :
    integral 0 W = integral (π/2) W ↔ W spatialOperator = 0 := by
  rw [factor,factor,← sub_eq_zero,← mul_sub]
  simp [sub_ne_zero.mpr less.ne',Real.pi_ne_zero]

theorem all_zero (W : Six ℝ → ℝ) (h : integral 0 W = integral (π/2) W)
    (s : ℝ) : integral s W = 0 := by
  rw [factor,(obstruction W).mp h,mul_zero,zero_mul]

def reports (F : Needle) (s W : ℝ) :=
  ∃ w : ℝ → ℝ, (∀ x, (patch s x).reads F (w x)) ∧ W = ∫ x in (0:ℝ)..2*π, w x

def totalWork (s : ℝ) := (4*π*localWork)*period s

theorem nonzero (s : ℝ) : 0 < totalWork s :=
  mul_pos (mul_pos (by positivity) positive) (physical s)

variable {F G : Needle} (p : F.Test) (q : Scale.doubles F)
include p q

theorem read (s W : ℝ) : reports F s W ↔ W = totalWork s := by
  have k := factor s (fun _ => localWork)
  constructor
  · rintro ⟨w,a,rfl⟩
    have b : w = fun x => 4*π*rod s x*localWork :=
      funext fun x => (work p q s x _).mp (a x)
    rw [b]
    exact k
  · rintro rfl
    exact ⟨_,fun x => (work p q s x _).mpr rfl,k.symm⟩

theorem unique (s : ℝ) :
    ∃! W, reports F s W ∧ 0 < W :=
  ⟨_,⟨(read p q s _).mpr rfl,nonzero s⟩,fun y a => (read p q s y).mp a.1⟩

theorem discrepancy (r : G.Test) (h : Scale.doubles G) {Y W : ℝ}
    (a : reports F 0 Y) (b : reports G (π/2) W) :
    0 < W ∧ Y/16 ≤ Y-W ∧ Y-W ≤ Y/8 ∧ W < Y := by
  rw [(read p q _ _).mp a,(read r h _ _).mp b]
  have z : 0 < 4*π*localWork := mul_pos (by positivity) positive
  refine ⟨nonzero _,?_⟩
  unfold totalWork
  have l := mul_le_mul_of_nonneg_left later.1 z.le
  have u := mul_le_mul_of_nonneg_left later.2 z.le
  exact ⟨by linarith only [u],by linarith only [l],mul_lt_mul_of_pos_left less z⟩

omit p q in
theorem compensated (s : ℝ) :
    (∫ x in (0:ℝ)..2*π, 4*π*rod s x*ein (normal s x) T) = 8*π^2 := by
  have h (x : ℝ) : 4*π*rod s x*ein (normal s x) T = 4*π := by
    rw [stress]
    simp only [T,normal,mul_zero,mul_one,sub_zero]
    have a := length s x
    field_simp
  simp_rw [h]
  rw [intervalIntegral.integral_const,smul_eq_mul]
  ring

end Tilt

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Tilt.factor
#print axioms SymmetryOrder.Controller.Calibration.Tilt.obstruction
#print axioms SymmetryOrder.Controller.Calibration.Tilt.all_zero
#print axioms SymmetryOrder.Controller.Calibration.Tilt.nonzero
#print axioms SymmetryOrder.Controller.Calibration.Tilt.read
#print axioms SymmetryOrder.Controller.Calibration.Tilt.unique
#print axioms SymmetryOrder.Controller.Calibration.Tilt.discrepancy
#print axioms SymmetryOrder.Controller.Calibration.Tilt.compensated
