import SymmetryOrder.Reaction.OperatorMass

noncomputable section

open Set Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Reaction.Coherent.Motion

open Prediction Rate Rate.Tomography Intrinsic Intrinsic.Operator

/-!
# From the measured short-time flux to two volume scans

For prescribed geometry in the history algebra there is one
choice of reference, two times, and arbitrary scan spaces.
-/

variable {A X Y Z V : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    {J : Set ℝ} (F : Motion A J) (iso : Flow.closed J F.flux)
    (p q ω : State A) (h : distinguish p q) (R : Geometry A X V)
    (μ : Measure X) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    {r s t : ℝ} (a : r ∈ J) (b : s ∈ J) (c : t ∈ J)
    (C : Joint.Channel A) (x l : ℝ)

include po so h hg hk

theorem calibrated {ν : Measure Y} {v : Y → X} {d : Register Y}
    (m : Measurable (panel ω R t G k)) (w : Measurable v) (cover : covers ν v μ)
    (cell : Cells ν d) (T : Y → selfAdjoint A) :
    let u := F.both iso c
    let i := gains (F.both iso a) p q ω C x l
    determines (channel u) ∧ 0 < i ∧
    (∀ D y j, gains u p q ω D y j = i) ∧
    (∀ z, 0 ≤ localMass ω (R.volume t z) G k (R.field t z)) ∧
    integrate u p q ω R t G k i d v T = R.total μ G k ω t := by
  have e := law (F.both iso a) p q ω C x l
  have z := Tomography.signal _ _ cstar h
  exact ⟨detected _,e.symm ▸ z,fun D y j => (law _ _ _ _ D y j).trans e.symm,
    fun _ => mass_nn ω _ hg hk _,
    receive _ _ _ _ _ (e.symm ▸ z) e m w cover cell T⟩

theorem stationary (f : R.fixed J)
    {α : Measure Y} {v : Y → X} {d : Register Y}
    (m : Measurable (panel ω R s G k)) (w : Measurable v) (cover : covers α v μ)
    (cell : Cells α d) (T : Y → selfAdjoint A)
    {β : Measure Z} {v' : Z → X} {d' : Register Z}
    (m' : Measurable (panel ω R t G k)) (w' : Measurable v') (cover' : covers β v' μ)
    (cell' : Cells β d') (T' : Z → selfAdjoint A) :
    let i := gains (F.both iso a) p q ω C x l
    integrate (F.both iso b) p q ω R s G k i d v T =
      integrate (F.both iso c) p q ω R t G k i d' v' T' := by
  have e := F.calibrated iso p q ω h R μ hg hk a b C x l m w cover cell T
  have g := F.calibrated iso p q ω h R μ hg hk a c C x l m' w' cover' cell' T'
  exact e.2.2.2.2.trans ((R.static μ G k ω F.region f b c).trans g.2.2.2.2.symm)

end SymmetryOrder.Reaction.Coherent.Motion
