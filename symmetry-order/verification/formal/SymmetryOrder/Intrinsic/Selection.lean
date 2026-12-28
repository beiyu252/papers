import SymmetryOrder.Intrinsic.SliceTest
import Mathlib.MeasureTheory.Function.StronglyMeasurable.Basic

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Operator

open Directional.Axes (Six)

/-!
# Countable selection of slice settings

Strong measurability of the target instruments suffices. The
selection works even when the slice algebra has no given topology.
-/

variable {A B X : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [MeasurableSpace X] (j : B →⋆ₐ[ℝ] A)

def countableTests (z : X → selfAdjoint B) :=
  ∀ g : selfAdjoint B → ℝ≥0∞, Measurable (fun x => g (z x))

theorem select (h : j.range.topologicalClosure = ⊤)
    {Y : X → selfAdjoint A} (m : StronglyMeasurable Y) {ε : ℝ} (p : 0 < ε) :
    ∃ z : X → selfAdjoint B, countableTests z ∧ ∀ x, ‖j (z x:B) - (Y x:A)‖ ≤ ε := by
  classical
  let ok (n : ℕ) (x : X) := dist (m.approx n x) (Y x) < ε/2
  have found (x : X) : ∃ n, ok n x :=
    (Metric.tendsto_nhds.mp (m.tendsto_approx x) (ε/2) (by positivity)).exists
  have measurable (n : ℕ) : MeasurableSet {x | ok n x} :=
    measurableSet_lt (((m.approx n).stronglyMeasurable.dist m).measurable) measurable_const
  choose z hz using fun y : selfAdjoint A => reachable j h y (half_pos p)
  refine ⟨fun x => z (m.approx (Nat.find (found x)) x),?_,?_⟩
  · intro g
    have t (n : ℕ) : Measurable (fun x => g (z (m.approx n x))) :=
      ((m.approx n).map (g ∘ z)).measurable
    exact Measurable.find t measurable found
  intro x
  let y := m.approx (Nat.find (found x)) x
  have v : dist (y:A) (Y x:A) < ε/2 := Nat.find_spec (found x)
  rw [dist_eq_norm] at v
  have w := dist_triangle (j (z y:B)) (y:A) (Y x:A)
  simp only [dist_eq_norm] at w
  exact w.trans ((add_le_add (hz y) v.le).trans_eq (add_halves ε))

variable [po : PartialOrder A] [so : StarOrderedRing A]
    (D : X → A) (F : X → Six (selfAdjoint A)) (L : X → ℝ) {k : ℝ} (hk : 0 ≤ k)

def regular := ∀ n, StronglyMeasurable (fun x => target (D x) hk (F x) (L x) n)

theorem selectable (h : j.range.topologicalClosure = ⊤) (m : regular D F L hk) :
    ∃ Z : X → ℕ → selfAdjoint B, (∀ n, countableTests (fun x => Z x n)) ∧
      ∀ x, close j (D x) hk (F x) (L x) (Z x) := by
  have p (n : ℕ) : 0 < Series.margin 1 n := by unfold Series.margin; positivity
  choose z a b using fun n => select j h (m n) (p n)
  exact ⟨fun x n => z n x,a,fun x n => b n x⟩

end SymmetryOrder.Intrinsic.Operator
