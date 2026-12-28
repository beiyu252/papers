import SymmetryOrder.Intrinsic.Nested
import SymmetryOrder.Intrinsic.QuantumFull

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Directional Rate
open Directional.Axes (Six)

/-!
# Two sources of instrument error

The first half of the tolerance goes to the finite polynomial.
The second half goes to approximating that polynomial inside the
accessible slice. The resulting settings work for all states.
-/

variable {A B X : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (j : B →⋆ₐ[ℝ] A) {k M₀ L₀ : ℝ}

def accurate (D : A) (F : Six (selfAdjoint A)) (k M L : ℝ) (z : ℕ → selfAdjoint B) :=
  ∀ n, ‖j (z n:B) - (polynomial D F k M L n:A)‖ ≤ Series.margin 1 n / 2

omit [StarModule ℝ B] in
theorem budget_split (D : A) (F : Six (selfAdjoint A))
    (hk : 0 ≤ k) (b : controlled k M₀ L₀ F) {z : ℕ → selfAdjoint B}
    (a : accurate j D F k M₀ L₀ z) : close j D hk F L₀ z := by
  intro n
  have t := dist_triangle (j (z n:B)) (polynomial D F k M₀ L₀ n:A) (target D hk F L₀ n:A)
  simp only [dist_eq_norm] at t
  exact t.trans ((add_le_add (a n) (accuracy D F hk b n)).trans_eq (add_halves _))

variable [MeasurableSpace X] (D : X → A) (F : X → Six (selfAdjoint A))
    (M L : X → ℝ)

def finite_regular (k : ℝ) :=
  ∀ n, StronglyMeasurable (fun x => polynomial (D x) (F x) k (M x) (L x) n)

theorem choose_ports (h : j.range.topologicalClosure = ⊤) (m : finite_regular D F M L k) :
    ∃ Z : X → ℕ → selfAdjoint B, (∀ n, countableTests (fun x => Z x n)) ∧
      ∀ x, accurate j (D x) (F x) k (M x) (L x) (Z x) := by
  have p (n : ℕ) : 0 < Series.margin 1 n / 2 := by unfold Series.margin; positivity
  choose z a b using fun n => select j h (m n) (p n)
  exact ⟨fun x n => z n x,a,fun x n => b n x⟩

variable {Y E : Type*} [MeasurableSpace Y] [AddCommGroup E] [Module ℝ E]
    (μ : Measure X) {G i : ℝ} (hg : 0 < G) (hk : 0 ≤ k) (hi : 0 < i)
    (P : Experiment E) (law : ∀ H c, gain P H c = i)

include hg hk hi law

theorem finite_scan (h : j.range.topologicalClosure = ⊤)
    (b : ∀ x, controlled k (M x) (L x) (F x)) (m : finite_regular D F M L k) :
    ∃ Z : X → ℕ → selfAdjoint B, (∀ x, accurate j (D x) (F x) k (M x) (L x) (Z x)) ∧
    ∀ (ω : State A) (u : Y → X) (ν : Measure Y) (d : Register Y),
      Measurable u → covers ν u μ → Cells ν d →
      Tendsto (fun n => d (detected j ω P Z G i n ∘ u)) atTop (𝓝 (quantumTotal ω D F μ G k)) := by
  obtain ⟨Z,z,a⟩ := choose_ports j D F M L h m
  refine ⟨Z,a,?_⟩
  intro ω u ν d hu v hd
  refine actual_limit j ω P D F L Z hg hk hi law (fun x => (b x).2.1)
    (fun x => ceiling (F x) hk (b x)) (fun x => budget_split j _ _ hk (b x) (a x)) ?_ hu v hd
  intro n
  exact z n (fun y => ENNReal.ofReal (actual j ω P G i (Series.margin 1 n) y))

end SymmetryOrder.Intrinsic.Operator
