import SymmetryOrder.Intrinsic.Operational
import SymmetryOrder.Intrinsic.Resolved

noncomputable section

open Set MeasureTheory Real
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Exchange.Dilation

open Directional Prediction Rate Rate.Tomography
open Directional.Axes (Six)
open Operator

/-!
# Measuring the total at arbitrary quantum access times

The actual low-level readout uses four biased gains: two for a
weighted polynomial and two for the volume weight. One and the
same estimator family works for every preparation state ω.
-/

variable {I E Z X Y V : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    (P : Dilation I E Z) (h : Tests P.K) (p q ω : State (Op E))

def apparatus (p q : State (Op E)) := observe (P.output p) (P.output q)

def estimator (h : Tests P.K) (x : selfAdjoint (Op E)) := (P.moments h x).choose

def readout (h : Tests P.K) (i : ℝ) (x : selfAdjoint (Op E)) :=
  averagePort (P.output ω) (P.apparatus p q) i (P.estimator h x)

variable [MeasurableSpace X] [MeasurableSpace Y]

def display (R : Geometry (Op E) X V) (t : ℝ) (h : Tests P.K)
    (L : X → ℝ) (G i : ℝ) {k : ℝ} (hk : 0 ≤ k) (n : ℕ) (x : X) :=
  let D := R.volume t x
  let u := P.readout p q ω h i
  ENNReal.ofReal ((u (wrap D (tap hk (R.field t x) (L x) n)) -
    k*u ⟨star D*D,IsSelfAdjoint.star_mul_self _⟩)/(8*π*G))

variable {G i k : ℝ} (hi : 0 < i) (law : ∀ H c, gain (P.apparatus p q) H c = i)
include hi law

theorem decoded (x : selfAdjoint (Op E)) : P.readout p q ω h i x = ω.ev x := by
  rw [readout,transfer _ _ hi law]
  exact congrArg ω.ev (P.moments h x).choose_spec.1

omit [MeasurableSpace X] in
theorem stages (R : Geometry (Op E) X V) (t : ℝ) (L : X → ℝ) (G : ℝ) (hk : 0 ≤ k) :
    P.display p q ω R t h L G i hk =
      wireAt ω (P.apparatus p q) (R.volume t) (R.field t) L G i hk := by
  funext n x
  dsimp only [display,wireAt]
  rw [P.decoded h p q ω hi law,P.decoded h p q ω hi law,
    Operator.display,transfer _ _ hi law]
  rfl

set_option maxHeartbeats 1600000 in
omit hi law in
theorem full (W : ℝ → Dilation I E Z) (test : ∀ t, Tests (W t).K)
    (R : Geometry (Op E) X V) (μ : Measure X) (p q ω : State (Op E))
    (sep : distinguish p q) (r : ℝ) (C H : Six (selfAdjoint (Op E))) (a : ℝ)
    (hg : 0 < G) (hk : 0 ≤ k) :
    let P := fun t => (W t).apparatus p q
    let base := fun t C H a =>
      Operator.sym ((W t).output ω) (P t) C H a +
      Operator.ord ((W t).output ω) (P t) C H a
    let i := base r C H a
    (∀ t, (W t).Universal ∧ ∀ u v : State (Op E),
      (∀ y : selfAdjoint (Op E), ((W t).output u).ev y = ((W t).output v).ev y) →
      ∀ x : selfAdjoint (Op E), u.ev x = v.ev x) ∧ 0 < i ∧
    (∀ t C' H' a', base t C' H' a' = i) ∧ directional R ∧
    (∀ t (L : X → ℝ),
      let w := (W t).display p q ω R t (test t) L G i hk
      (∀ x, 0 < L x) → (∀ x, ‖Operator.load k (R.field t x)‖ ≤ L x^2) →
      (∀ n, Measurable (w n)) →
      ∀ (u : Y → X) (ν : Measure Y) (d : Register Y),
        Measurable u → covers ν u μ → Cells ν d →
        (⨆ n, d (w n ∘ u)) = R.total μ G k ω t) ∧
    (∀ J, IsOpen J → R.fixed J → ∀ s ∈ J, ∀ t ∈ J,
      R.total μ G k ω s = R.total μ G k ω t) := by
  dsimp only
  have e (t : ℝ) (U B : Six (selfAdjoint (Op E))) (b : ℝ) :
      Operator.sym ((W t).output ω) ((W t).apparatus p q) U B b +
        Operator.ord ((W t).output ω) ((W t).apparatus p q) U B b = (observe p q).I :=
    (Operator.sum _ _ _ _ _).trans ((W t).preserved (test t) p q)
  rw [e r]
  have pos := Tomography.signal p q cstar sep
  have all (t) := (W t).criterion.mp (test t)
  refine ⟨fun t => ⟨all t,(W t).identifies (test t)⟩, pos,e,directions R,?_,
    fun _ o f _ hs _ ht => R.static μ G k ω o f hs ht⟩
  intro t L hl b m u ν d hu v hd
  rw [(W t).stages (test t) p q ω pos (all t p q)] at m ⊢
  exact integrate ω _ hg hk pos (all t p q) _ _ _ hl b m hu v hd

end SymmetryOrder.Intrinsic.Exchange.Dilation
