import ForceStandard

/-!
# Absolute work from two directional readings

A stroke is performed in a calibration apparatus, with control
parameter in the unit interval. This is independent of the time
development of the gravitational system. We prove integrability,
path independence, existence of a stroke from the null setting,
and the absolute value identified by these experiments.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Force
open Real

open MeasureTheory

structure Stroke where
  x : ℝ → ℝ
  s : ℝ → ℝ
  dx : ℝ → ℝ
  ds : ℝ → ℝ
  cx : ContinuousOn x (Icc 0 1)
  cs : ContinuousOn s (Icc 0 1)
  vx : ContinuousOn dx (Icc 0 1)
  vs : ContinuousOn ds (Icc 0 1)
  north : ∀ t ∈ Icc (0:ℝ) 1, 0 ≤ x t
  east : ∀ t ∈ Icc (0:ℝ) 1, 0 ≤ s t
  active : ∀ t ∈ Ioo (0:ℝ) 1, 0 < x t + s t
  first : ∀ t ∈ Ioo (0:ℝ) 1, HasDerivAt x (dx t) t
  second : ∀ t ∈ Ioo (0:ℝ) 1, HasDerivAt s (ds t) t

namespace Stroke
variable (P : Stroke) (D : Needle)

def read (t : ℝ) := D.X (P.x t) (P.s t) * P.dx t + D.Y (P.x t) (P.s t) * P.ds t
def work := ∫ t in (0:ℝ)..1, P.read D t

def level (t : ℝ) := radius D.bias (P.x t) (P.s t)

theorem continuous : ContinuousOn (P.level D) (Icc 0 1) :=
  (((continuousOn_const.add P.cx).pow 2).add (P.cs.pow 2)).sqrt

variable {D} (h : D.Test)
include h

theorem away {t : ℝ} (a : t ∈ Ioo (0:ℝ) 1) : 0 < P.level D t :=
  positive (Needle.nonnegative h) (P.north _ (Ioo_subset_Icc_self a))
    (P.east _ (Ioo_subset_Icc_self a)) (P.active _ a)

theorem relation {t : ℝ} (a : t ∈ Ioo (0:ℝ) 1) :
    P.level D t * P.read D t = (D.bias+P.x t)*P.dx t + P.s t*P.ds t := by
  have y := Needle.vector h (P.north _ (Ioo_subset_Icc_self a))
    (P.east _ (Ioo_subset_Icc_self a))
  rw [level,read,mul_add,← mul_assoc,y.1,← mul_assoc,y.2]

theorem derivative {t : ℝ} (a : t ∈ Ioo (0:ℝ) 1) :
    HasDerivAt (P.level D) (P.read D t) t := by
  have e := P.away h a
  have u := (((P.first _ a).const_add D.bias).pow 2).add ((P.second _ a).pow 2)
  have k : (D.bias+P.x t)^2+(P.s t)^2 ≠ 0 := (sqrt_pos.mp e).ne'
  convert u.sqrt k using 1
  simp only [Pi.add_apply,Pi.pow_apply,Nat.cast_ofNat,Nat.reduceSub,pow_one]
  change _ = _/(2*P.level D t)
  rw [eq_div_iff (by positivity)]
  linarith only [P.relation h a]

theorem regular : ContinuousOn (P.read D) (Ioo 0 1) := by
  have k : ContinuousOn (fun t =>
      ((D.bias+P.x t)*P.dx t + P.s t*P.ds t)/P.level D t) (Ioo 0 1) :=
    (((continuousOn_const.add P.cx).mul P.vx).add (P.cs.mul P.vs) |>.mono Ioo_subset_Icc_self).div
      ((P.continuous D).mono Ioo_subset_Icc_self) (fun _ a => (P.away h a).ne')
  exact k.congr (fun t ht => (eq_div_iff (P.away h ht).ne').mpr (by
    rw [mul_comm,P.relation h ht]))

theorem speed {t : ℝ} (a : t ∈ Ioo (0:ℝ) 1) :
    ‖P.read D t‖ ≤ ‖P.dx t‖ + ‖P.ds t‖ := by
  have y := h.unit _ _ (P.north _ (Ioo_subset_Icc_self a)) (P.east _ (Ioo_subset_Icc_self a))
  have i : ‖D.X (P.x t) (P.s t)‖ ≤ 1 := by
    rw [Real.norm_eq_abs]
    exact abs_le.mpr (by constructor <;> nlinarith only [y,sq_nonneg (D.Y (P.x t) (P.s t))])
  have j : ‖D.Y (P.x t) (P.s t)‖ ≤ 1 := by
    rw [Real.norm_eq_abs]
    exact abs_le.mpr (by constructor <;> nlinarith only [y,sq_nonneg (D.X (P.x t) (P.s t))])
  unfold read
  apply (norm_add_le _ _).trans
  rw [norm_mul,norm_mul]
  exact add_le_add (mul_le_of_le_one_left (norm_nonneg _) i)
    (mul_le_of_le_one_left (norm_nonneg _) j)

theorem integrable : IntervalIntegrable (P.read D) volume 0 1 := by
  have e : IntegrableOn (fun t => ‖P.dx t‖+‖P.ds t‖) (Ioo 0 1) volume :=
    (P.vx.norm.add P.vs.norm).integrableOn_Icc.mono_set Ioo_subset_Icc_self
  rw [intervalIntegrable_iff_integrableOn_Ioo_of_le zero_le_one]
  exact Integrable.mono' e ((P.regular h).aestronglyMeasurable measurableSet_Ioo)
    ((ae_restrict_mem measurableSet_Ioo).mono fun _ t => P.speed h t)

theorem difference : P.work D = P.level D 1 - P.level D 0 :=
  intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le zero_le_one (P.continuous _)
    (fun _ a => P.derivative h a) (P.integrable h)

theorem independent (Q : Stroke) (a : P.x 0 = Q.x 0) (b : P.s 0 = Q.s 0)
    (c : P.x 1 = Q.x 1) (d : P.s 1 = Q.s 1) : P.work D = Q.work D := by
  simp only [difference P h,difference Q h,level,a,b,c,d]

end Stroke

namespace Stroke

/-- A single admissible path works even for zero final load. -/
def route (x s : ℝ) (a : 0 ≤ x) (b : 0 ≤ s) : Stroke where
  x t := t*x+t*(1-t)
  s t := t*s
  dx t := x+1-2*t
  ds _ := s
  cx := by fun_prop
  cs := by fun_prop
  vx := by fun_prop
  vs := continuousOn_const
  north _ h := add_nonneg (mul_nonneg h.1 a) (mul_nonneg h.1 (sub_nonneg.mpr h.2))
  east _ h := mul_nonneg h.1 b
  active _ h := add_pos_of_pos_of_nonneg
    (add_pos_of_nonneg_of_pos (mul_nonneg h.1.le a) (mul_pos h.1 (sub_pos.mpr h.2)))
    (mul_nonneg h.1.le b)
  first t _ := by
    convert ((hasDerivAt_id' t).mul_const x).add
      ((hasDerivAt_id' t).mul ((hasDerivAt_id' t).const_sub 1)) using 1
    ring
  second t _ := by simpa only [one_mul] using (hasDerivAt_id' t).mul_const s

end Stroke

namespace Needle
variable (D : Needle)

/-- Operational relation indexed by signed trace m and squared
shear amplitude v. No endpoint primitive occurs in this relation. -/
def identifiesWork (m v w : ℝ) :=
  ∃ P : Stroke, P.x 0 = 0 ∧ P.s 0 = 0 ∧ P.x 1 = |m| ∧ P.s 1 = √v ∧ P.work D = w

variable {D} (h : D.Test)
include h

theorem absolute (m : ℝ) {v w : ℝ} (p : 0 ≤ v) :
    D.identifiesWork m v w ↔ w = Intrinsic.response D.bias m v := by
  have compute (P : Stroke) (a : P.x 0 = 0) (b : P.s 0 = 0)
      (c : P.x 1 = |m|) (d : P.s 1 = √v) :
      P.work D = Intrinsic.response D.bias m v := by
    rw [P.difference h,Stroke.level,Stroke.level,c,d,a,b,radius,radius,sq_sqrt p]
    simp only [zero_pow (by decide : 2 ≠ 0),add_zero,sqrt_sq (nonnegative h)]
    rfl
  constructor
  · rintro ⟨P,a,b,c,d,rfl⟩
    exact compute P a b c d
  · rintro rfl
    let P := Stroke.route |m| (√v) (abs_nonneg _) (sqrt_nonneg _)
    have a : P.x 0 = 0 := by simp [P,Stroke.route]
    have b : P.s 0 = 0 := by simp [P,Stroke.route]
    have c : P.x 1 = |m| := by simp [P,Stroke.route]
    have d : P.s 1 = √v := by simp [P,Stroke.route]
    exact ⟨P,a,b,c,d,compute P a b c d⟩

theorem unique (m : ℝ) {v : ℝ} (p : 0 ≤ v) : ∃! w, D.identifiesWork m v w :=
  ⟨_,(absolute h m p).mpr rfl,fun _ e => (absolute h m p).mp e⟩

theorem positive_work {m v w : ℝ} (p : 0 ≤ v) (u : D.identifiesWork m v w) :
    |m| ≤ w ∧ (w = 0 ↔ m = 0 ∧ v = 0) := by
  rw [(absolute h m p).mp u]
  exact ⟨Intrinsic.lower _ _ p,Intrinsic.vanishes (nonnegative h) p⟩

omit h in
theorem anisotropic {m v : ℝ} (p : 0 < v) :
    Function.Injective (fun k : ℝ => Intrinsic.response k m v) := by
  intro k l e
  have a := (Intrinsic.exact_scale (m := m) k p).2
  change Intrinsic.response k m v = Intrinsic.response l m v at e
  rw [e] at a
  exact a.trans (Intrinsic.exact_scale (m := m) l p).2.symm

theorem same_unit {E : Needle} (p : E.Test) (c : D.X 1 1 = E.X 1 1)
    (d : D.Y 1 1 = E.Y 1 1) {m v w : ℝ} (a : 0 ≤ v) :
    D.identifiesWork m v w ↔ E.identifiesWork m v w := by
  have u := (identifies h p c d zero_le_one zero_le_one (by norm_num)).1
  rw [absolute h m a,absolute p m a,u]

theorem reference_matters (m : ℝ) {v : ℝ} (a : 0 < v) :
    ∃ E : Needle, E.Test ∧ ∀ w, D.identifiesWork m v w → ¬ E.identifiesWork m v w := by
  refine ⟨standard (D.bias+1),Standard.test (add_nonneg (nonnegative h) zero_le_one),?_⟩
  intro w u j
  have p := (absolute h m a.le).mp u
  have d := (absolute (Standard.test (add_nonneg (nonnegative h) zero_le_one)) m a.le).mp j
  rw [Standard.calibration] at d
  have e := anisotropic (m := m) a (show Intrinsic.response D.bias m v =
    Intrinsic.response (D.bias+1) m v from p.symm.trans d)
  linarith

end Needle

end Force
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Force.Stroke.continuous
#print axioms SymmetryOrder.Controller.Force.Stroke.away
#print axioms SymmetryOrder.Controller.Force.Stroke.relation
#print axioms SymmetryOrder.Controller.Force.Stroke.derivative
#print axioms SymmetryOrder.Controller.Force.Stroke.regular
#print axioms SymmetryOrder.Controller.Force.Stroke.speed
#print axioms SymmetryOrder.Controller.Force.Stroke.integrable
#print axioms SymmetryOrder.Controller.Force.Stroke.difference
#print axioms SymmetryOrder.Controller.Force.Stroke.independent
#print axioms SymmetryOrder.Controller.Force.Needle.absolute
#print axioms SymmetryOrder.Controller.Force.Needle.unique
#print axioms SymmetryOrder.Controller.Force.Needle.positive_work
#print axioms SymmetryOrder.Controller.Force.Needle.anisotropic
#print axioms SymmetryOrder.Controller.Force.Needle.same_unit
#print axioms SymmetryOrder.Controller.Force.Needle.reference_matters
