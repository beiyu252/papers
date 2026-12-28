import SymmetryOrder.Intrinsic.SliceTest

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Rate Directional
open Directional.Axes (Six)

/-!
# Convergence of totals made from accessible slice data

The estimates may oscillate. Clipping, the one-sided certificate
and Fatou's inequality avoid any dominated-integrability assumption.
-/

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    {μ : Measure X} {ν : Measure Y} {u : Y → X} {d : Register Y}

theorem lower_limit {w : ℕ → X → ℝ≥0∞} {f : X → ℝ≥0∞}
    (m : ∀ n, Measurable (w n)) (h : ∀ n x, w n x ≤ f x)
    (l : ∀ x, Tendsto (fun n => w n x) atTop (𝓝 (f x)))
    (hu : Measurable u) (v : covers ν u μ) (hd : Cells ν d) :
    Tendsto (fun n => d (w n ∘ u)) atTop (𝓝 (bulk μ f)) := by
  have e (n : ℕ) := scan hu v hd (m n)
  simp_rw [e]
  refine tendsto_of_le_liminf_of_limsup_le ?_ ?_
  · have z := lintegral_liminf_le (μ := μ) m
    simp_rw [fun x => (l x).liminf_eq] at z
    exact z
  exact limsup_le_iSup.trans (iSup_le fun n => lintegral_mono (h n))

variable {A B E : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [AddCommGroup E] [Module ℝ E] (j : B →⋆ₐ[ℝ] A)
    [po : PartialOrder A] [so : StarOrderedRing A] (ω : State A) (P : Experiment E)
    (D : X → A) (F : X → Six (selfAdjoint A)) (L : X → ℝ)
    (Z : X → ℕ → selfAdjoint B) {G k i : ℝ}

def detected (G i : ℝ) (n : ℕ) (x : X) :=
  ENNReal.ofReal (actual j ω P G i (Series.margin 1 n) (Z x n))

theorem actual_limit (hg : 0 < G) (hk : 0 ≤ k) (hi : 0 < i) (law : ∀ H c, gain P H c = i)
    (hL : ∀ x, 0 < L x) (b : ∀ x, ‖load k (F x)‖ ≤ L x^2)
    (a : ∀ x, close j (D x) hk (F x) (L x) (Z x))
    (m : ∀ n, Measurable (detected j ω P Z G i n))
    (hu : Measurable u) (v : covers ν u μ) (hd : Cells ν d) :
    Tendsto (fun n => d (detected j ω P Z G i n ∘ u)) atTop
      (𝓝 (quantumTotal ω D F μ G k)) := by
  refine lower_limit m ?_ ?_ hu v hd
  · intro n x
    exact ENNReal.ofReal_le_ofReal (sub_nonneg.mp
      (certificate j ω P (D x) hk (F x) hg hi law (hL x) (b x) (a x) n).1)
  intro x
  exact ENNReal.tendsto_ofReal
    (measured_limit j ω P (D x) hk (F x) hg hi law (hL x) (b x) (a x))

end SymmetryOrder.Intrinsic.Operator
