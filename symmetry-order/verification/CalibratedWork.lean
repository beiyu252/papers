import DoubleQubit

/-!
# From measured Pauli ratios to the predicted gravitational work

A single pilot can supply both the comparison score and the
calibration trials. A separate pilot also works at an identically
zero comparison. The endpoint addition is arbitrary on the specified
endpoint space and is held fixed during each needle variation.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
open scoped Matrix.Norms.L2Operator MatrixOrder Circuit
namespace Pilot
variable (U : Pilot) {Y : Type*} (V : Assay Y) (p : V.needle.Test)
    {B C : Bench Pauli.Q} {P : Patch} {W : ℝ}

include p in
theorem residual (f : Y → ℝ) (h : P.reads (V.addEnd f).needle W) (B C : Bench Pauli.Q) :
    0 ≤ P.amount-W ∧ P.amount-W ≤
      P.V*(2*(U.ratio p B one_pos-U.ratio p C (by norm_num : (0:ℝ)<2))) := by
  rw [V.unchanged] at h
  rw [← U.bias,← Scale.offset p]
  exact P.drift p h

variable (e : U.passes p B C)
include e

theorem calibrated {D : Drive} (A : Calibration.Trial D)
    {L : Band} {t : ℝ} (h : A.normal t L P) (f : Y → ℝ)
    (s : ℝ) (T : Band) (i : Fin 2) (n j : ℕ) :
    P.reads (V.addEnd f).needle W ↔
      W = √((Network.estimate L.b L.g (A.measure s T i n j))^2 + P.shearTerm) := by
  rw [V.unchanged]
  exact A.law p ((U.test p B C).mp e) h _ _ _ _ _

theorem one_trial {L : Band} {t : ℝ} (h : U.A.normal t L P) (f : Y → ℝ) :
    P.reads (V.addEnd f).needle W ↔
      W = √((Network.estimate L.b L.g U.amount)^2+P.shearTerm) :=
  U.calibrated V p e U.A h f U.s U.line U.i U.n U.j

theorem source {D : Drive} (H : Standards D) {M : Type*} [CStarAlgebra M]
    {L R : LineField M} (S : Carriers L) (T : Carriers R) {x y : ℝ}
    (a : S.station D x) (b : T.station D y) {Z : Band} {t : ℝ}
    (h : (H.prepare S T a b).normal t Z P)
    (f : Y → ℝ) (s z w : ℝ) :
    P.reads (V.addEnd f).needle W ↔ W =
      √((Network.estimate Z.b Z.g (response (H.reading L R s z w)))^2+P.shearTerm) := by
  rw [V.unchanged]
  exact H.forecast S T a b h p ((U.test p B C).mp e) _ _ _ U.line

theorem static {X : Type*} {J : Set ℝ} (R : Frame X J)
    {D : Drive} (A : Calibration.Trial D) (a : R.coupled A)
    (j : Convex ℝ J) (h : R.still) {s t M : ℝ} (l : s ∈ J) (r : t ∈ J)
    (f g : Y → ℝ)
    (u : (R.atTime s l).reads (V.addEnd f).needle M)
    (v : (R.atTime t r).reads (V.addEnd g).needle W) : M = W := by
  rw [V.unchanged] at u v
  have q := (U.test p B C).mp e
  exact R.static A p q a j h l r p q u v

end Pilot

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Pilot.residual
#print axioms SymmetryOrder.Controller.Calibration.Pilot.calibrated
#print axioms SymmetryOrder.Controller.Calibration.Pilot.one_trial
#print axioms SymmetryOrder.Controller.Calibration.Pilot.source
#print axioms SymmetryOrder.Controller.Calibration.Pilot.static
