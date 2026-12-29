import FieldWork

/-!
# Dual calibration and the directional energy relation

Physical work is defined by pointer strokes, information by a network
of quantum experiments and directional rates by moving rods. The
result includes separate error terms for an incomplete interface and
an uncertain force calibration.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Force
open Real

namespace Dynamic
open Network
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Rulers.Periods E J) {s t G W : ℝ}

/-- Work on a unit-volume sample, followed by the volume conversion.
The curvature unit is converted by the independently measured G. -/
def reports (D : Needle) (G t W : ℝ) :=
  ∃ w, D.identifiesWork (Cell.pair (U.h t)) (Cell.excess (U.h t)) w ∧
    W = Cell.volume (U.y t) * (w/(8*π*G))

variable {D : Needle} (p : D.Test)
include p

theorem value : reports U D G t W ↔ W = U.total G D.bias t := by
  have a : 0 ≤ Cell.excess (U.h t) := by rw [Cell.unequal]; positivity
  rw [Rulers.Periods.total,Cell.directional]
  constructor
  · rintro ⟨w,l,rfl⟩
    rw [(Needle.absolute p _ a).mp l]
    rfl
  · rintro rfl
    exact ⟨_,(Needle.absolute p _ a).mpr rfl,rfl⟩

theorem unique (G t : ℝ) : ∃! W, reports U D G t W :=
  ⟨_,(value U p).mpr rfl,fun _ w => (value U p).mp w⟩

def root (k m v z : ℝ) := √((k*v+m)^2+v^2*z) - k*v

theorem relation (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1) (w : reports U D G t W) :
    let M := U.F.value (U.y t) (U.ref s hs)
    let V := Cell.volume (U.y t)
    0 < M ∧ M ≤ W ∧ W = root D.bias M V (Cell.excess (U.h t)) := by
  intro M V
  have b := U.shear hs ht unit D.bias
  rw [← (value U p).mp w] at b
  obtain ⟨r,h,e⟩ := b
  have a : 0 < V := inv_pos.mpr (Cell.npos (U.ready _ ht))
  have k := Needle.nonnegative p
  have j := r.trans_le h
  have u : (D.bias*V+M)^2+V^2*Cell.excess (U.h t) = (W+D.bias*V)^2 := by
    unfold M V
    linarith only [e]
  refine ⟨r,h,?_⟩
  rw [root,u,Real.sqrt_sq (by positivity),add_sub_cancel_right]

variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A] (R : Decoder A E)

theorem meter (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1) (w : reports U D G t W) :
    let Z := U.R.read s hs
    let Y := U.infer G D.bias t (R.signal Z)
    0 ≤ W-Y ∧ W-Y ≤ 24*U.R.g t*√(R.error Z/2) ∧ (W = Y ↔ R.fits Z) ∧
    W = Intrinsic.spatialLaw G D.bias 1 1
      (1/(U.y t).1) (1/(U.y t).2.1) (1/(U.y t).2.2)
      ((U.h t).1/(U.y t).1) ((U.h t).2.1/(U.y t).2.1) ((U.h t).2.2/(U.y t).2.2) 0 := by
  rw [(value U p).mp w]
  exact R.directional U hs ht unit (Needle.nonnegative p)

theorem prediction (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1) (w : reports U D G t W)
    (fit : R.fits (U.R.read s hs)) :
    let i := R.signal (U.R.read s hs)
    let M := Network.estimate (U.R.b t) (U.R.g t) i
    0 < M ∧ M ≤ W ∧ W = root D.bias M (Cell.volume (U.y t)) (Cell.excess (U.h t)) := by
  intro i M
  have a : M = U.F.value (U.y t) (U.ref s hs) := by
    obtain ⟨x,y⟩ := U.spectroscopy t ht
    unfold M i
    rw [(R.fair _).mp fit,estimate,x,y,Rulers.Periods.ref,Rulers.Rule.value,Rulers.decode]
    ring
  rw [a]
  exact relation U p hs ht unit w

end Dynamic

namespace Dynamic
open Network
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
    {J : Set ℝ} (U : Rulers.Periods E J) {s t G W : ℝ}
    [Nontrivial A] [PartialOrder A] [StarOrderedRing A] (R : Decoder A E)

theorem drift (ht : t ∈ J) (unit : 8*π*G = 1) (i : ℝ) {k l : ℝ} (hk : 0 ≤ k) (h : k ≤ l) :
    let a := U.infer G k t i
    let b := U.infer G l t i
    0 ≤ a-b ∧ a-b ≤ Cell.volume (U.y t)*(l-k) := by
  have m : 0 ≤ Cell.excess (U.h t) := by rw [Cell.unequal];positivity
  have a : 0 ≤ Cell.volume (U.y t) := (inv_pos.mpr (Cell.npos (U.ready _ ht))).le
  dsimp only [Rulers.Periods.infer,Intrinsic.charge]
  rw [unit,div_one,div_one,← mul_sub]
  exact ⟨mul_nonneg a (Force.range hk h m _).1,
    mul_le_mul_of_nonneg_left (Force.range hk h m _).2 a⟩

variable {D : Needle} (p : D.Test)
include p

theorem interval (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1)
    (w : reports U D G t W) {L : Trial} (b : L.covers D) :
    let i := R.signal (U.R.read s hs)
    let Y := fun k => U.infer G k t i
    let e := 24*U.R.g t*√(R.error (U.R.read s hs)/2)
    Y L.hi ≤ W ∧ W ≤ Y L.lo + e ∧
      Y L.lo + e - Y L.hi ≤ Cell.volume (U.y t)*(L.hi-L.lo)+e := by
  intro i Y e
  obtain ⟨r,k,_,_⟩ := meter U p R hs ht unit w
  have u := L.certified p b
  have z : 0 ≤ L.lo := le_max_left ..
  have a := (drift U ht unit i (Needle.nonnegative p) u.2).1
  have d := (drift U ht unit i z u.1).1
  have h := (drift U ht unit i z (u.1.trans u.2)).2
  unfold Y e
  unfold i at *
  exact ⟨by linarith only [a,r],by linarith only [d,k],by linarith only [h]⟩

open scoped Matrix.Norms.L2Operator MatrixOrder Circuit

/-- The same positive recorded sum normalizes the two calibration
trials and determines the material mark at the later event. -/
theorem calibrated (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1) (w : reports U D G t W)
    (fit : R.fits (U.R.read s hs)) (visible : 0 < R.signal (U.R.read s hs))
    (B : Bench Pauli.Q) :
    let Z := U.R.read s hs
    let i := R.signal Z
    let P := Network.Port.problem R.interface Z.x Z.y
    let a := Qubit.probe p zero_le_one zero_le_one
    let k := B.mean a P i Qubit.z / B.mean a P i Qubit.x - 1
    let M := Network.estimate (U.R.b t) (U.R.g t) i
    0 ≤ k ∧ 0 < M ∧ M ≤ W ∧ W = root k M (Cell.volume (U.y t)) (Cell.excess (U.h t)) := by
  intro Z i P a k M
  have c : k = D.bias := Qubit.calibrates p B P visible (R.transmit Z)
  rw [c]
  exact ⟨Needle.nonnegative p,prediction U p R hs ht unit w fit⟩

end Dynamic

end Force
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Force.Dynamic.value
#print axioms SymmetryOrder.Controller.Force.Dynamic.unique
#print axioms SymmetryOrder.Controller.Force.Dynamic.relation
#print axioms SymmetryOrder.Controller.Force.Dynamic.meter
#print axioms SymmetryOrder.Controller.Force.Dynamic.prediction
#print axioms SymmetryOrder.Controller.Force.Dynamic.drift
#print axioms SymmetryOrder.Controller.Force.Dynamic.interval
#print axioms SymmetryOrder.Controller.Force.Dynamic.calibrated
