import WeightedMarker

/-!
# Encoding the clock comparison in two source preparations

Coherently send half the dark output to two orthogonal tags. The
remaining probability goes to the common arm. The probe cost uses
the complete device, controller, clock and interaction. The source law
below is evaluated on those amplitudes, not defined by a fitted score.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open SpatialLimit.Shift
open Intrinsic.Exchange

def encode {r : ℝ} (p : 0 ≤ r ∧ r ≤ 1) : PairSource where
  a := (√(1-r/2) : ℝ)
  b := (√(r/2) : ℝ)
  total := by
    rw [Complex.norm_real,Complex.norm_real,Real.norm_eq_abs,Real.norm_eq_abs,
        sq_abs,sq_abs,sq_sqrt (by linarith [p.2]),sq_sqrt (by linarith [p.1])]
    ring

theorem fraction {r : ℝ} (p : 0 ≤ r ∧ r ≤ 1) : ‖(encode p).a‖^2 = 1-r/2 := by
  simp only [encode,Complex.norm_real,Real.norm_eq_abs,sq_abs,
    sq_sqrt (by linarith [p.2] : 0 ≤ 1-r/2)]

def response (r : ℝ) := r/2-r^2/8

theorem modulus {x y : ℝ} (p : 0 ≤ x ∧ x ≤ 1) (q : 0 ≤ y ∧ y ≤ 1) :
    |x-y|/4 ≤ |response x-response y| ∧ |response x-response y| ≤ |x-y|/2 := by
  have e : response x-response y = (x-y)*(4-x-y)/8 := by unfold response; ring
  rw [e,abs_div,abs_mul,abs_of_pos (by linarith [p.2,q.2] : 0 < 4-x-y),
      abs_of_pos (show (0:ℝ)<8 by norm_num)]
  constructor
  · linarith [mul_le_mul_of_nonneg_left (show (2:ℝ) ≤ 4-x-y by linarith [p.2,q.2])
      (abs_nonneg (x-y))]
  · linarith [mul_le_mul_of_nonneg_left (show 4-x-y ≤ 4 by linarith [p.1,q.1])
      (abs_nonneg (x-y))]

theorem nonnegative {r : ℝ} (p : 0 ≤ r ∧ r ≤ 1) :
    r/4 ≤ response r ∧ response r ≤ 3/8 := by
  unfold response
  constructor <;> nlinarith [p.1,p.2]

structure Trial (D : Drive) where
  H : Standards D
  R : Moving.Path
  S : Moving.Path
  left : D.operates R
  right : D.operates S

namespace Trial
variable {D : Drive} (A : Trial D)

def r (t : ℝ) := A.H.contrast A.R A.S t

theorem range (t : ℝ) : 0 ≤ A.r t ∧ A.r t ≤ 1 :=
  (A.H.frame t).range _ _

def preparation (t : ℝ) := encode (A.range t)
def sample (t : ℝ) {b g : ℝ} (h : 0 ≤ b) (p : 0 < g) := (A.preparation t).sample h p

/-- Actual simultaneous readout, all four gains on. -/
def amount (t : ℝ) {b g : ℝ} (h : 0 ≤ b) (p : 0 < g)
    (C : Bench (Intrinsic.Exchange.Op Shift.H)) (α l : ℝ) :=
  (A.sample t h p).value C 1 1 1 1 α l

theorem observed (t : ℝ) {b g : ℝ} (h : 0 ≤ b) (p : 0 < g)
    (C : Bench (Intrinsic.Exchange.Op Shift.H)) (α l : ℝ) :
    A.amount t h p C α l = response (A.r t) := by
  rw [amount,Tag.Reading.sum,sample,PairSource.information,preparation,fraction,response]
  ring

theorem identifies (t : ℝ) {b g : ℝ} (h : 0 ≤ b) (p : 0 < g)
    (C : Bench (Intrinsic.Exchange.Op Shift.H)) (α l : ℝ) :
    0 < A.amount t h p C α l ↔ A.R ≠ A.S := by
  rw [A.observed]
  have a := A.H.detectable A.left A.right t
  constructor
  · intro e f
    have z : A.r t = 0 := (A.H.equal A.left A.right t).mpr f
    rw [z,response] at e
    norm_num at e
  · intro d
    exact lt_of_lt_of_le (div_pos (a.mpr d) (by norm_num)) (nonnegative (A.range t)).1

theorem conserved (s t : ℝ) {b g v w : ℝ} (h : 0 ≤ b) (p : 0 < g) (i : 0 ≤ v) (j : 0 < w)
    (C E : Bench (Intrinsic.Exchange.Op Shift.H)) (α l δ m : ℝ) :
    A.amount s h p C α l = A.amount t i j E δ m := by
  rw [A.observed,A.observed,r,r,A.H.conserved A.left A.right s t]

theorem load (t : ℝ) {b g : ℝ} (h : 0 ≤ b) (p : 0 < g) :
    (A.sample t h p).source = b+(29+12*A.r t)*g := by
  rw [sample,PairSource.normal,preparation,fraction]
  ring

theorem transfer (s t : ℝ) {b g v w : ℝ} (h : 0 ≤ b) (p : 0 < g) (i : 0 ≤ v) (j : 0 < w)
    (C : Bench (Intrinsic.Exchange.Op Shift.H)) (α l : ℝ) :
    (A.sample t i j).source = Network.estimate v w (A.amount s h p C α l) := by
  rw [A.conserved s t h p i j C C α l 0 0,amount,Tag.Reading.sum]
  exact (A.sample t i j).prediction

theorem same_spectrum (s t : ℝ) {b g : ℝ} (h : 0 ≤ b) (p : 0 < g)
    (C : Bench (Intrinsic.Exchange.Op Shift.H)) :
    (A.sample s h p).source = (A.sample t h p).source := by
  exact (A.transfer s s h p h p C 0 1).trans (A.transfer s t h p h p C 0 1).symm

end Trial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.fraction
#print axioms SymmetryOrder.Controller.Calibration.modulus
#print axioms SymmetryOrder.Controller.Calibration.nonnegative
#print axioms SymmetryOrder.Controller.Calibration.Trial.range
#print axioms SymmetryOrder.Controller.Calibration.Trial.observed
#print axioms SymmetryOrder.Controller.Calibration.Trial.identifies
#print axioms SymmetryOrder.Controller.Calibration.Trial.conserved
#print axioms SymmetryOrder.Controller.Calibration.Trial.load
#print axioms SymmetryOrder.Controller.Calibration.Trial.transfer
#print axioms SymmetryOrder.Controller.Calibration.Trial.same_spectrum
