import ClockCode

/-!
# Selecting an absolute work standard by a two-setting force test

The comparison of two directions on a load ray involves no
integrated work, information score or clock trajectory. A single
doubling experiment determines how far the inferred work can be
from its zero-bias value at every anisotropic input.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
namespace Scale
variable (D : Needle)

/-- Measured normal-to-shear ratio on the diagonal load ray. -/
def ratio (r : ℝ) := D.X r r / D.Y r r
def doubles := ratio D 1 = ratio D 2
def difference := 2 * (ratio D 1 - ratio D 2)

variable {D} (h : D.Test)
include h

theorem measured {r : ℝ} (p : 0 < r) :
    ratio D r = (D.bias+r)/r := by
  obtain ⟨x,y⟩ := Needle.vector h p.le p.le
  have a : D.Y r r ≠ 0 := right_ne_zero_of_mul (y.trans_ne p.ne')
  rw [ratio,div_eq_div_iff a p.ne']
  rw [← x]
  calc
    _ = D.X r r * (radius D.bias r r * D.Y r r) :=
      congrArg (D.X r r * ·) y.symm
    _ = _ := by ring

theorem offset : difference D = D.bias := by
  rw [difference,measured h one_pos,measured h (by norm_num : (0:ℝ) < 2)]
  ring

theorem selects : doubles D ↔ D.bias = 0 := by
  rw [doubles,← offset h,difference]
  constructor <;> intro e <;> linarith

theorem all_scales :
    doubles D ↔ ∀ r : ℝ, 0 < r → ratio D r = 1 := by
  constructor
  · intro e r p
    rw [measured h p,(selects h).mp e,zero_add,div_self p.ne']
  · intro e
    rw [doubles,e 1 one_pos,e 2 (by norm_num)]

theorem absolute (d : doubles D) (m : ℝ) {v w : ℝ} (p : 0 ≤ v) :
    D.identifiesWork m v w ↔ w = √(m^2+v) := by
  rw [Needle.absolute h m p,(selects h).mp d]
  simp [Intrinsic.response]

theorem unique (d : doubles D) (m : ℝ) {v : ℝ} (p : 0 ≤ v) :
    ∃! w, ∀ E : Needle, E.Test → doubles E → E.identifiesWork m v w := by
  refine ⟨√(m^2+v),fun _ q r => (absolute q r m p).mpr rfl,?_⟩
  intro z e
  exact (absolute h d m p).mp (e D h d)

theorem uniform {m v w : ℝ} (p : 0 ≤ v) (u : D.identifiesWork m v w) :
    0 ≤ √(m^2+v)-w ∧ √(m^2+v)-w ≤ difference D := by
  rw [offset h,(Needle.absolute h m p).mp u,Intrinsic.response]
  have k := Needle.nonnegative h
  have m0 := abs_nonneg m
  have b : |m| ≤ √(m^2+v) := by
    rw [← Real.sqrt_sq_eq_abs]
    exact Real.sqrt_le_sqrt (by linarith)
  have c : m^2+v ≤ (D.bias+|m|)^2+v := by nlinarith [sq_abs m]
  have a := Real.sqrt_le_sqrt c
  refine ⟨?_,by linarith⟩
  have e : √((D.bias+|m|)^2+v) ≤ D.bias + √(m^2+v) := by
    apply Real.sqrt_le_iff.mpr
    constructor
    · positivity
    nlinarith [Real.sq_sqrt (show 0 ≤ m^2+v by positivity),sq_abs m,
      mul_le_mul_of_nonneg_left b k]
  linarith

omit h in
theorem possible : (Force.standard 0).Test ∧ doubles (Force.standard 0) :=
  ⟨Standard.test le_rfl,(selects (Standard.test le_rfl)).mpr (Standard.calibration 0)⟩

omit h in
theorem independent : (Force.standard 1).Test ∧ ¬doubles (Force.standard 1) := by
  have a := Standard.test (show (0:ℝ) ≤ 1 by norm_num)
  refine ⟨a,?_⟩
  rw [selects a,Standard.calibration]
  norm_num

end Scale

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Scale.measured
#print axioms SymmetryOrder.Controller.Calibration.Scale.offset
#print axioms SymmetryOrder.Controller.Calibration.Scale.selects
#print axioms SymmetryOrder.Controller.Calibration.Scale.all_scales
#print axioms SymmetryOrder.Controller.Calibration.Scale.absolute
#print axioms SymmetryOrder.Controller.Calibration.Scale.unique
#print axioms SymmetryOrder.Controller.Calibration.Scale.uniform
#print axioms SymmetryOrder.Controller.Calibration.Scale.possible
#print axioms SymmetryOrder.Controller.Calibration.Scale.independent
