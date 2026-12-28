import SymmetryOrder.Intrinsic.VacuumPath

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Intrinsic.Spherical.Tidal

open Prediction Directional Rate Rate.Tomography
open Directional.Axes (Six)

/-!
# An arbitrary probability survey of a connected vacuum region

The observer may change the sampling distribution, slice, clock
and frame at different sites. The two local derivative experiments
are required at each sampled site. Their time labels can vary.
-/

structure Visit (e : Event) where
  row : ℝ → Event
  origin : row 0 = e
  timestamp : ℝ → ℝ

variable {X Y V : Type*} [AddCommGroup V] [Module ℝ V] {e : Event}
    {D : Region X} {v : Y → X}

def visit (P : ℝ → Experiment V) (A : Visit e) : Probe V e :=
  ⟨A.row,A.origin,P ∘ A.timestamp⟩

structure Survey (D : Region X) (v : Y → X) where
  first : ∀ y, Visit (D.chart (v y))
  second : ∀ y, Visit (D.chart (v y))
  axes : ∀ y, let e := D.chart (v y)
    HasDerivAt (fun s => ((first y).row s).R) (e.j.u*e.R) 0 ∧
    HasDerivAt (fun s => ((first y).row s).j.u) e.j.Tu 0 ∧
    HasDerivAt (fun s => ((first y).row s).j.b) e.j.Tb 0
  cross : ∀ y, let e := D.chart (v y)
    HasDerivAt (fun s => ((second y).row s).R) (e.j.b*e.R) 0 ∧
    HasDerivAt (fun s => ((second y).row s).j.u) e.j.Xu 0 ∧
    HasDerivAt (fun s => ((second y).row s).j.b) e.j.Xb 0

def report (S : Survey D v) (P : ℝ → Experiment V) (G i : ℝ) (y : Y) :=
  (visit P (S.first y)).amount (visit P (S.second y)) G i

variable (P : ℝ → Experiment V) {i : ℝ} (hi : 0 < i) (law : ∀ t H c, gain (P t) H c = i)

include hi law in
theorem point (S : Survey D v) (G : ℝ) (y : Y) (x : X) :
    report S P G i y = charge G (D.chart x) := by
  have t {e : Event} (A : Visit e) : (visit P A).tuned i :=
    fun t => law (A.timestamp t)
  exact ((visit P (S.first y)).read hi (t _) (visit P (S.second y)) (t _)
    (S.axes y) (S.cross y) (D.vacuum (v y)) G).trans (across D G _ x)

variable [MeasurableSpace Y] (ν : Measure Y) [IsProbabilityMeasure ν]

include hi law in
theorem mean (S : Survey D v) (G : ℝ) (x : X) :
    (∫ y, report S P G i y ∂ν) = charge G (D.chart x) := by
  have w : report S P G i = fun _ => charge G (D.chart x) :=
    funext (fun y => point P hi law S G y x)
  rw [w]
  simp

variable {A B I W : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {j : ℝ → B →⋆ₐ[ℝ] A}

include po so in
theorem recovered (M : Precision.Device j W I) (noport : ∀ t, M.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    {G : ℝ} (hg : 0 < G) (S : Survey D v) (x : X) (f : ℝ → ℝ)
    (test : Tests G (D.chart x).R f) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧
    (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∫ y, report S (detector p q j) G i y ∂ν) = f (D.chart x).j.round := by
  obtain ⟨a,b⟩ := kept p q M noport sep r H c
  refine ⟨fun t => M.identifies noport t,a,b,?_⟩
  rw [mean _ a b ν S G x,charge,(D.chart x).j.form (D.chart x).pos (D.chart x).length,
    (standard_rule hg f).mp test,calibrated]

end SymmetryOrder.Intrinsic.Spherical.Tidal
