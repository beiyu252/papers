import CausalScan

/-!
# Quantitative exclusion of the escaping flash

The score at each received station can use a different band and
clock time. Its sampling probability may change at every stage.
Propagation, not a spatial activity cutoff, controls the readout.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open SpatialLimit.Shift
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Sampling
namespace Trial
variable {D : Drive} (A : Trial D) (i : Fin 2)

def array := (Instrument.setup A.R i).array

theorem secure : (A.array i).G.covered :=
  ((Instrument.setup A.R i).isolated (Instrument.closed A.R i)).1

def partS (t : ℝ) (B : Band) (n j : ℕ) :=
  (A.terminal i n j).sym (A.sample t B.base B.gap)

def partO (t : ℝ) (B : Band) (n j : ℕ) :=
  (A.terminal i n j).ord (A.sample t B.base B.gap)

def score := response (A.r 0)

theorem at_rest (t : ℝ) : response (A.r t) = A.score := by
  rw [score,r,r,A.H.conserved A.left A.right t 0]

theorem total (t : ℝ) (B : Band) (n j : ℕ) :
    A.partS i t B n j + A.partO i t B n j = A.score :=
  (A.intact t B.base B.gap i n j).trans (A.at_rest t)

theorem score_range : 0 ≤ A.score ∧ A.score ≤ 3/8 :=
  ⟨(div_nonneg (A.range 0).1 (by norm_num)).trans
    (nonnegative (A.range 0)).1,(nonnegative (A.range 0)).2⟩

theorem interval (t : ℝ) (B : Band) (n j : ℕ) :
    0 ≤ A.partO i t B n j ∧ A.partO i t B n j ≤ A.score := by
  have a := A.total i t B n j
  have m : 0 ≤ Lattice.noise i n j := le_trans (A.terminal i n j).charge
    (Instrument.setting i A.R A.left n j).le
  have z : A.partS i t B n j = A.score/(1+Lattice.noise i n j) := by
    rw [partS,(A.factors t B.base B.gap i n j).1,A.at_rest,Lattice.readout]
    ring
  have d := A.score_range.1
  have u : A.partS i t B n j ≤ A.score := by
    rw [z]
    exact div_le_self d (by linarith)
  have v : 0 ≤ A.partS i t B n j := by rw [z]; positivity
  constructor <;> linarith

theorem off (t : ℝ) (B : Band) {n j : ℕ} (l : j < 2^n) :
    A.partO i t B n j = 0 := by
  rw [partO,(A.factors t B.base B.gap i n j).2,
    (Lattice.quiet i (fun d => l.not_ge d.2.2)).2,mul_zero]

variable (t : ℕ → ℕ → ℝ) (B : ℕ → ℕ → Band)

def symmetry (n j : ℕ) := A.partS i (t n j) (B n j) n j
def order (n j : ℕ) := A.partO i (t n j) (B n j) n j

theorem limited (n : ℕ) : bounded (A.order i t B n) := by
  intro j
  have p := A.interval i (t n j) (B n j) n j
  exact ⟨p.1,p.2.trans (A.score_range.2.trans (by norm_num))⟩

theorem quiet (j : ℕ) : Tendsto (fun n => A.order i t B n j) atTop (𝓝 0) := by
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop j] with n u
  exact (A.off i _ _ (u.trans_lt Nat.lt_two_pow_self)).symm

theorem balance_scan (P : Detector) (n : ℕ) :
    P.mean (A.symmetry i t B n) = A.score-P.mean (A.order i t B n) := by
  rw [← P.diff A.score (A.limited i t B n)]
  apply congrArg P.mean
  exact funext fun j => eq_sub_of_add_eq (A.total i _ _ n j)

theorem tail_bound (P : Detector) {n k : ℕ} (a : k ≤ 2^n) :
    P.mean (A.order i t B n) ≤ A.score*P.tail k := by
  have r : P.mean (fun j => Sampling.far k j*A.score) = A.score*P.tail k := by
    rw [mul_comm,Sampling.Detector.tail,Sampling.Detector.mean,Sampling.Detector.mean,
      ← (P.exists_sum (binary _)).tsum_mul_right]
    simp_rw [mul_assoc]
  rw [← r]
  refine P.compare (A.limited i t B n) ?_ ?_
  · intro j
    simp only [Sampling.far]
    split
    · rw [one_mul]
      exact ⟨A.score_range.1,A.score_range.2.trans (by norm_num)⟩
    · simp
  intro j
  simp only [Sampling.far]
  split
  · rw [one_mul]
    exact (A.interval i _ _ _ _).2
  · rename_i e
    rw [zero_mul,order,A.off i _ _ (lt_of_lt_of_le (not_le.mp e) a)]

end Trial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Trial.secure
#print axioms SymmetryOrder.Controller.Calibration.Trial.at_rest
#print axioms SymmetryOrder.Controller.Calibration.Trial.total
#print axioms SymmetryOrder.Controller.Calibration.Trial.score_range
#print axioms SymmetryOrder.Controller.Calibration.Trial.interval
#print axioms SymmetryOrder.Controller.Calibration.Trial.off
#print axioms SymmetryOrder.Controller.Calibration.Trial.limited
#print axioms SymmetryOrder.Controller.Calibration.Trial.quiet
#print axioms SymmetryOrder.Controller.Calibration.Trial.balance_scan
#print axioms SymmetryOrder.Controller.Calibration.Trial.tail_bound
