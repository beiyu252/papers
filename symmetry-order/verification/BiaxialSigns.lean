import BiaxialWork

/-!
# What the instantaneous measured data fail to determine

The mixed torus examples agree at u=1 on all three principal
rulers and speeds, the initial marker, comparison score, volume,
curvature, shear and work. Pressures are additional data. Their
inference cannot be replaced by a conservation postulate.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
namespace Biaxial

structure Reading where
  sizes : Tri
  rates : Tri
  geometry : Patch
  line : Band
  amount : ℝ
  meter : ℝ

namespace Mix
variable (K : Mix) {d : Drive} (A : Trial d)

def snapshot : Reading :=
  let B := K.band A one_pos
  ⟨(width 1,width 1,K.length 1),(H 1,H 1,K.speed 1),K.cell one_pos,B,
    A.measure 1 B 0 0 0,K.value 1⟩

theorem matched (L : Mix) : K.snapshot A = L.snapshot A := by
  have v : K.band A one_pos = L.band A one_pos := by simp only [band,K.tuned,L.tuned]
  have e : K.cell one_pos = L.cell one_pos := by
    simp only [cell,K.joint.1,L.joint.1,K.joint.2.2,L.joint.2.2]
  rw [snapshot,snapshot]
  simp only [v,e,K.initial.1,L.initial.1,K.joint.2.2,L.joint.2.2,value,K.first,L.first]

theorem faithful {F : Needle} (p : F.Test) (q : Scale.doubles F) :
    (K.snapshot A).geometry.reads F (K.snapshot A).meter ∧
    (K.snapshot A).amount = A.score ∧
    (K.snapshot A).geometry.shearTerm = 16/405 := by
  refine ⟨(K.actual A one_pos p q).mpr rfl,(A.signal _ _ _ _ _).trans (A.at_rest 1),?_⟩
  change (K.cell one_pos).shearTerm = _
  rw [K.deviation one_pos,K.displacement]
  norm_num

theorem response : D K.mass 1 = 4*(3*K.l-2)/27 := by
  rw [D,(K.derivative one_pos).deriv,K.variation,clock]
  ring

end Mix

def left : Mix := ⟨0,le_rfl,zero_le_one⟩
def right : Mix := ⟨1,zero_le_one,le_rfl⟩
def critical : Mix := ⟨7/9,by norm_num,by norm_num⟩
def cancel : Mix := ⟨2/3,by norm_num,by norm_num⟩

theorem speeds :
    D left.value 1 < 0 ∧ D critical.value 1 = 0 ∧ 0 < D right.value 1 := by
  rw [left.slope_work,critical.slope_work,right.slope_work]
  exact ⟨div_neg_of_neg_of_pos (by norm_num [left]) (mul_pos (by norm_num) left.still_positive),
    by norm_num [critical],div_pos (by norm_num [right])
      (mul_pos (by norm_num) right.still_positive)⟩

theorem independent :
    (D cancel.mass 1 = 0 ∧ D cancel.value 1 < 0) ∧
    (0 < D critical.mass 1 ∧ D critical.value 1 = 0) := by
  rw [cancel.response,cancel.slope_work,critical.response]
  exact ⟨⟨by norm_num [cancel],div_neg_of_neg_of_pos (by norm_num [cancel])
    (mul_pos (by norm_num) cancel.still_positive)⟩,
    by norm_num [critical],speeds.2.1⟩

theorem no_formula {d : Drive} (A : Trial d) (f : Reading → ℝ) :
    ¬ ∀ K : Mix, f (K.snapshot A) = D K.value 1 := by
  intro h
  have a := h left
  rw [left.matched A right,h] at a
  exact (lt_trans speeds.1 speeds.2.2).ne a.symm

end Biaxial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.matched
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.faithful
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.response
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.speeds
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.independent
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.no_formula
