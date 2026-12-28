import SymmetryOrder.Intrinsic.Relay
import SymmetryOrder.Intrinsic.Ports

noncomputable section

open Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Exchange

open Directional Prediction Rate Rate.Tomography
open Directional.Axes (Six)
open Operator

/-!
# From auxiliary measurements to a gravitational readout

All access times refer to one preparation algebra. A history law is
specified by its preparation state on that algebra. The system and
the auxiliary outputs together are normalized at each time. No
condition on a time generator or time translations enters.
-/

def directional {A X V : Type*} [CStarAlgebra A] (R : Geometry A X V) :=
  ∀ t, R.ready t → ∀ x l, HasDerivAt (R.rod t x l)
    (R.lapse t x • Axes.read (R.tensor t x) l) t

theorem directions {A X V : Type*} [CStarAlgebra A] (R : Geometry A X V) :
    directional R := fun _ h x => (R.exact_tensor h x _).mp rfl

variable {E I X V Y : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [Fintype I] [MeasurableSpace X] [MeasurableSpace Y]
    (W : ℝ → Packet I (Op E)) (test : ∀ t, (W t).Tested)
    (R : Geometry (Op E) X V) (μ : Measure X) (p q ω : State (Op E))
    (sep : distinguish p q) (r : ℝ) (C H : Six (selfAdjoint (Op E))) (a : ℝ)
    {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)

def reference (r : ℝ) (C H : Six (selfAdjoint (Op E))) (a : ℝ) :=
  Operator.sym ((W r).output ω) ((W r).test p q) C H a +
  Operator.ord ((W r).output ω) ((W r).test p q) C H a

include test

theorem silent (t : ℝ) : (W t).Silent := (W t).intensities.mp (test t)

theorem from_ports (t : ℝ) :
    (W t).Universal ∧
    ∀ u v : State (Op E),
      (∀ y : selfAdjoint (Op E), ((W t).output u).ev y = ((W t).output v).ev y) →
      ∀ x : selfAdjoint (Op E), u.ev x = v.ev x :=
  ⟨(W t).criterion.mp (silent W test t),(W t).identifies ((W t).gram.mp (silent W test t))⟩

theorem equal :
    reference W p q ω r C H a = (observe p q).I :=
  (Operator.sum _ _ _ _ _).trans ((W r).conservation ((W r).gram.mp (silent W test r)) p q)

omit test in
theorem necessary :
    (∀ t, (W t).Tested) ↔ ∀ t, (W t).Universal :=
  forall_congr' fun t => (W t).intensities.trans (W t).criterion

include sep hg hk

set_option maxHeartbeats 1800000 in
theorem full :
    let i := reference W p q ω r C H a
    (∀ t, (W t).Universal) ∧ 0 < i ∧
    (∀ t C' H' a', reference W p q ω t C' H' a' = i) ∧
    directional R ∧
    (∀ t x, 0 ≤ localMass ω (R.volume t x) G k (R.field t x)) ∧
    (∀ t (L : X → ℝ),
      let wire := (W t).wire p q ω (R.volume t) (R.field t) L (silent W test t) G i hk
      (∀ x, 0 < L x) → (∀ x, ‖Operator.load k (R.field t x)‖ ≤ L x^2) →
      (∀ n, Measurable (wire n)) →
      ∀ (u : Y → X) (ν : Measure Y) (d : Register Y),
        Measurable u → covers ν u μ → Cells ν d →
        (⨆ n, d (wire n ∘ u)) = R.total μ G k ω t) ∧
    (∀ J, IsOpen J → R.fixed J → ∀ s ∈ J, ∀ t ∈ J,
      R.total μ G k ω s = R.total μ G k ω t) := by
  dsimp only
  rw [equal W test]
  have hi := Tomography.signal p q cstar sep
  refine ⟨fun t => (from_ports W test t).1,hi,equal W test p q ω,directions R,
    fun t x => mass_nn ω _ hg hk _,?_,?_⟩
  · intro t L hl b m u ν d hu v hd
    exact (W t).integrates (silent W test t) p q ω hi ((from_ports W test t).1 p q)
      _ _ _ hg hk hl b m hu v hd
  intro J o f s hs t ht
  exact R.static μ G k ω o f hs ht

end SymmetryOrder.Intrinsic.Exchange
