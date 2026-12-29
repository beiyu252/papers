import JointMirror

/-!
# From the terminal hybrid score to force work

The two rays for a source trial enter through the same realized
geometrical channel. No score or report from the future is among
the inputs. The marked-source law and the force experiment are
independent physical tests. Exact recovery requires a sufficient
two-ray interface. The amount may be infinite in a spatial survey.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


namespace Hybrid
open Intrinsic.Exchange
variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

/-- Laboratory settings. The two preparations differ in their rays.
The geometric input is deliberately held fixed in this comparison. -/
structure Meter (A E : Type*) [CStarAlgebra A] [Nontrivial A] [PartialOrder A]
    [StarOrderedRing A] [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E] where
  u : ℝ
  a : 0 ≤ u
  D : Drive
  Y : Family A u D
  r : Y.paths
  j : A →⋆ₐ[ℝ] Op E
  B : Bench A
  n : ℕ
  e : ℕ
  x : ℝ
  l : ℝ

namespace Meter
variable (Q : Meter A E)

def decoder : Network.Decoder A E where
  u := Q.u
  passive := Q.a
  link := (Q.Y.rig Q.r).array
  closed := (Q.Y.rig Q.r).isolated (Q.Y.sealed Q.r)
  interface := Q.j
  bench := Q.B
  step := Q.n
  edge := Q.e
  weights _ := 1
  bias := Q.x
  gain := Q.l

def state (v : Ray E) :=
  atPhase (Q.Y.index Q.Y.start Q.r) (restrictState (ray v) Q.j)
def result (v : Ray E) := (Q.state v).along (Q.Y.transport Q.a)
def charge := Q.Y.nn Q.r Q.n Q.e Q.B Q.x Q.l

def sym (Z : Tag.Reading E) := symmetry (Q.result Z.x) (Q.result Z.y) Q.charge
def ord (Z : Tag.Reading E) := order (Q.result Z.x) (Q.result Z.y) Q.charge
def total (Z : Tag.Reading E) := Q.sym Z + Q.ord Z

theorem counts (Z : Tag.Reading E) :
    Q.total Z = (Network.Port.problem Q.j Z.x Z.y).I := by
  rw [total,sym,ord,result,result,← Q.Y.weighted Q.charge Q.a]
  exact fibre Q.charge _ _ _

theorem two (Z : Tag.Reading E) : Q.total Z = Q.decoder.signal Z :=
  (Q.counts Z).trans (Q.decoder.transmit Z).symm

theorem matched (Z : Tag.Reading E) :
    Network.estimate Z.b Z.g (Q.total Z) = Z.source ↔
    Network.Port.sufficient Q.j Z.x Z.y := by
  rw [Q.two]
  exact Q.decoder.exact_source _

theorem error (Z : Tag.Reading E) :
    let d := Z.source - Network.estimate Z.b Z.g (Q.total Z)
    0 ≤ d ∧ d ≤ 24*Z.g*√(Network.Port.error Q.j Z.x Z.y / 2) := by
  rw [Q.two]
  exact Q.decoder.source_interval _

open Force
open scoped Matrix.Norms.L2Operator MatrixOrder Circuit

variable {s t G W : ℝ} {J : Set ℝ} {F : Needle}

theorem relation (U : Rulers.Periods E J) (p : F.Test)
    (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1)
    (w : Dynamic.reports U F G t W)
    (fit : Network.Port.sufficient Q.j (U.R.read s hs).x (U.R.read s hs).y) :
    let i := Q.total (U.R.read s hs)
    let m := Network.estimate (U.R.b t) (U.R.g t) i
    0 < m ∧ m ≤ W ∧
      W = Dynamic.root F.bias m (Cell.volume (U.y t)) (Cell.excess (U.h t)) := by
  rw [Q.two]
  exact Dynamic.prediction U p Q.decoder hs ht unit w fit

theorem actual (U : Rulers.Periods E J) (p : F.Test)
    (hs : s ∈ J) (ht : t ∈ J) (unit : 8*π*G = 1)
    (w : Dynamic.reports U F G t W)
    (fit : Network.Port.sufficient Q.j (U.R.read s hs).x (U.R.read s hs).y)
    (visible : 0 < Q.total (U.R.read s hs)) (B : Bench Pauli.Q) :
    let Z := U.R.read s hs
    let i := Q.total Z
    let P := Network.Port.problem Q.j Z.x Z.y
    let a := Qubit.probe p zero_le_one zero_le_one
    let k := B.mean a P i Qubit.z / B.mean a P i Qubit.x - 1
    let m := Network.estimate (U.R.b t) (U.R.g t) i
    0 ≤ k ∧ 0 < m ∧ m ≤ W ∧
      W = Dynamic.root k m (Cell.volume (U.y t)) (Cell.excess (U.h t)) := by
  dsimp only
  rw [Q.two] at visible ⊢
  exact Dynamic.calibrated U Q.decoder p hs ht unit w fit visible B

theorem rigid (U : Tag.Sphere E J) (p : F.Test) (hs : s ∈ J) (ht : t ∈ J)
    (unit : 8*π*G = 1)
    (fit : Network.Port.sufficient Q.j (U.lab.read s hs).x (U.lab.read s hs).y)
    (fixed : U.a s = U.a t) :
    let i := Q.total (U.lab.read s hs)
    U.energy G F.bias s = Network.estimate (U.b (U.a s)) (U.g (U.a s)) i ∧
      U.energy G F.bias s = U.energy G F.bias t := by
  rw [Q.two]
  exact ⟨(Q.decoder.round U hs hs unit (Needle.nonnegative p)).2.mpr fit,
    Q.decoder.rigid U hs ht unit (Needle.nonnegative p) fit fixed⟩

end Meter

namespace Survey
open Force
variable {X V : Type*} [MeasurableSpace X] {J : Set ℝ} (Q : X → Meter A E)
    (U : Rulers.Survey E X V J) {s t : ℝ} {F : Needle}

def packet (s : ℝ) (hs : s ∈ J) (x : X) :=
  (Q x).total ((U.element x).read s hs)

def sufficient (s : ℝ) (hs : s ∈ J) :=
  ∀ x, Network.Port.sufficient (Q x).j
    ((U.element x).read s hs).x ((U.element x).read s hs).y

theorem values (hs : s ∈ J) :
    packet Q U s hs = Network.Field.packet (fun x => (Q x).decoder) U s hs :=
  funext fun _ => Meter.two _ _

theorem static (p : F.Test) (hs : s ∈ J) (ht : t ∈ J)
    (o : IsOpen J) (j : IsPreconnected J) (f : sufficient Q U s hs) (h : U.atRest) :
    ∃! e, Plate.reports F U.rods U.G s e ∧ Plate.reports F U.rods U.G t e ∧
      e = U.reading (packet Q U s hs) F.bias s := by
  rw [values]
  exact Plate.static p (fun x => (Q x).decoder) U hs ht o j f h

theorem motion (p : F.Test) (hs : s ∈ J) (ht : t ∈ J)
    (f : sufficient Q U s hs) {e : ENNReal} :
    Plate.reports F U.rods U.G t e ↔ e = U.reading (packet Q U s hs) F.bias t := by
  rw [values]
  exact Plate.packet p (fun x => (Q x).decoder) U hs ht f

end Survey

end Hybrid

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Hybrid.Meter.counts
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Meter.two
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Meter.matched
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Meter.error
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Meter.relation
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Meter.actual
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Meter.rigid
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Survey.values
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Survey.static
#print axioms SymmetryOrder.Controller.Moving.Hybrid.Survey.motion
