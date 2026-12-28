import SymmetryOrder.Intrinsic.QuantumLaw
import SymmetryOrder.Intrinsic.Selection
import SymmetryOrder.Intrinsic.Fatou

noncomputable section

open Set MeasureTheory Real Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Rate Rate.Tomography
open Directional.Axes (Six)

/-!
# From isolated response to a total on any calibrated scan

All finite-stage ports on the receiving side are elements of the
instantaneous slice algebra. The approximation works for every
preparation. Only geometric instruments set the dynamic range.
-/

namespace Geometry

variable {A X V : Type*} [CStarAlgebra A] [MeasurableSpace X]
    (R : Geometry A X V) (μ : Measure X) (G k : ℝ) (ω : State A)

def total (t : ℝ) := quantumTotal ω (R.volume t) (R.field t) μ G k

theorem static {J : Set ℝ} (o : IsOpen J) (f : R.fixed J)
    {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) :
    R.total μ G k ω s = R.total μ G k ω t := by
  obtain ⟨a,b⟩ := R.rigid o f hs ht
  rw [total,total,a,b]

end Geometry

variable {A B I T X V Y : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [NormedAddCommGroup T] [NormedSpace ℝ T] {j : ℝ → B →⋆ₐ[ℝ] A}
    [MeasurableSpace X] [MeasurableSpace Y]
    (M : Precision.Device j T I) (iso : ∀ t, M.port t = 0)
    (R : Geometry A X V) (μ : Measure X) (p q ω : State A)
    (sep : distinguish p q) (r : ℝ) (C H : Six (selfAdjoint B)) (a : ℝ)
    {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)

include M iso po so

theorem test (t : ℝ) : determines (j t) ∧ Universal (j t) := by
  have h := M.identifies iso t
  exact ⟨h,(criterion _ cstar).2 h⟩

include sep hg hk

theorem full :
    let i := initial p q ω j r C H a
    let P := detector p q j
    (∀ t, determines (j t) ∧ Universal (j t)) ∧ 0 < i ∧
    (∀ t C' H' a', initial p q ω j t C' H' a' = i) ∧
    (∀ t Y b, port (restrictState ω (j t)) (P t) Y b +
      other (restrictState ω (j t)) (P t) Y b = i) ∧
    (∀ t, R.ready t → ∀ x l, HasDerivAt (R.rod t x l)
      (R.lapse t x • Axes.read (R.tensor t x) l) t) ∧
    (∀ t x, 0 ≤ localMass ω (R.volume t x) G k (R.field t x)) ∧
    (∀ t, ∀ L : X → ℝ, (∀ x, 0 < L x) → (∀ x, ‖load k (R.field t x)‖ ≤ L x^2) →
      regular (R.volume t) (R.field t) L hk →
      ∃ Z : X → ℕ → selfAdjoint B, (∀ x, close (j t) (R.volume t x) hk (R.field t x) (L x) (Z x)) ∧
      ∀ (u : Y → X) (ν : Measure Y) (d : Register Y),
        Measurable u → covers ν u μ → Cells ν d →
        Tendsto (fun n => d (detected (j t) ω (P t) Z G i n ∘ u)) atTop (𝓝 (R.total μ G k ω t))) ∧
    (∀ J, IsOpen J → R.fixed J → ∀ s ∈ J, ∀ t ∈ J, R.total μ G k ω s = R.total μ G k ω t) := by
  obtain ⟨hi,b,g,l⟩ := kept p q ω j sep cstar (fun t => (test M iso t).2) r C H a
  refine ⟨test M iso,hi,b,g,fun t h x => (R.exact_tensor h x _).mp rfl,
    fun t x => mass_nn ω _ hg hk _,?_,fun _ o f _ hs _ ht => R.static μ G k ω o f hs ht⟩
  intro t L hL u m
  obtain ⟨Z,z,c⟩ := selectable (j t) (R.volume t) (R.field t) L hk (M.dense iso t) m
  refine ⟨Z,c,?_⟩
  intro y ν d hy v hd
  refine actual_limit (j t) ω (detector p q j t) _ _ L Z hg hk hi (l t) hL u c ?_ hy v hd
  intro n
  exact z n (fun Y => ENNReal.ofReal
    (actual (j t) ω (detector p q j t) G (initial p q ω j r C H a) (Series.margin 1 n) Y))

end SymmetryOrder.Intrinsic.Operator
