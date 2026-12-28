import SymmetryOrder.Intrinsic.FiniteRelay

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Exchange.Dilation

open Directional Prediction Rate Rate.Tomography
open Directional.Axes (Six)
open Operator

/-!
# Complete finite-stage protocol from input-independent port intensities

The dilation and the geometry may both vary in time. Every stage
uses only a polynomial and two offset gains at each site. Limits
are taken on the resulting measured quantities.
-/

variable {I E Z X Y V : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    [MeasurableSpace X] [MeasurableSpace Y] {G k : ℝ}

set_option maxHeartbeats 3600000 in
theorem protocol (W : ℝ → Dilation I E Z) (test : ∀ t, Tests (W t).K)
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
    (∀ t (M L : X → ℝ),
      let w := (W t).stream (test t) p q ω (R.volume t) (R.field t) M L G k i
      (∀ x, Operator.controlled k (M x) (L x) (R.field t x)) →
      (∀ n, Measurable (w n)) →
      ∀ (u : Y → X) (ν : Measure Y) (d : Register Y),
        Measurable u → covers ν u μ → Cells ν d →
        Tendsto (fun n => d (w n ∘ u)) atTop (𝓝 (R.total μ G k ω t))) ∧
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
  intro t M L b m u ν d hu v hd
  exact (W t).finite_total (test t) p q ω hg hk pos (all t p q)
    (R.volume t) (R.field t) M L b m hu v hd

end SymmetryOrder.Intrinsic.Exchange.Dilation
