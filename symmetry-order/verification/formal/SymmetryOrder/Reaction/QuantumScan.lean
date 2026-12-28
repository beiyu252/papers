import SymmetryOrder.Reaction.Access
import SymmetryOrder.Intrinsic.QuantumFull

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Reaction.Joint

open Directional Prediction Rate Rate.Tomography Intrinsic
open Intrinsic.Operator

/-!
# Reading operators with arbitrary stress channels at every scan point
-/

variable {A B I T X V Y : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [NormedAddCommGroup T] [NormedSpace ℝ T] {j : ℝ → B →⋆ₐ[ℝ] A}
    (M : Precision.Device j T I) (iso : ∀ t, M.port t = 0)
    (p q ω : State A)


variable [MeasurableSpace X] [MeasurableSpace Y] (R : Geometry A X V) (μ : Measure X)
    {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)

def meter (Z : X → ℕ → selfAdjoint B) (t G i : ℝ) (n : ℕ) (x : X)
    (T : selfAdjoint B) :=
  ENNReal.ofReal ((read (restrictState ω (j t)) (detector p q j t) (Z x n) T i -
    Series.margin 1 n)/(8*π*G))

include M iso po so hk hg

theorem scan (h : distinguish p q) (r t : ℝ) (C : Channel B) (a l : ℝ)
    (L : X → ℝ) (hL : ∀ x, 0 < L x) (b : ∀ x, ‖Operator.load k (R.field t x)‖ ≤ L x^2)
    (m : regular (R.volume t) (R.field t) L hk) :
    let i := basis p q ω j r C a l
    ∃ Z : X → ℕ → selfAdjoint B, (∀ x, close (j t) (R.volume t x) hk (R.field t x) (L x) (Z x)) ∧
      ∀ (u : Y → X) (ν : Measure Y) (d : Register Y),
        Measurable u → covers ν u μ → Cells ν d → ∀ T : ℕ → Y → selfAdjoint B,
        Tendsto (fun n => d (fun y => meter (j := j) p q ω Z t G i n (u y) (T n y))) atTop
          (𝓝 (R.total μ G k ω t)) := by
  let i := basis p q ω j r C a l
  obtain ⟨hi,law⟩ := signal M iso p q ω h r t C a l
  have eq : i = (detector p q j t).I :=
    (law 0 0).symm.trans (Intrinsic.sum _ _ _)
  obtain ⟨Z,z,c⟩ := selectable (j t) (R.volume t) (R.field t) L hk (M.dense iso t) m
  refine ⟨Z,c,?_⟩
  intro u ν d hu v hd S
  have f (n : ℕ) : (fun y => meter (j := j) p q ω Z t G i n (u y) (S n y)) =
      detected (j t) ω (detector p q j t) Z G i n ∘ u := by
    funext y
    rw [meter,replace _ _ hi eq]
    rfl
  refine Filter.Tendsto.congr' (Eventually.of_forall fun n => congrArg d (f n).symm) ?_
  refine actual_limit (j t) ω (detector p q j t) _ _ L Z hg hk hi law hL b c ?_ hu v hd
  intro n
  exact z n (fun Y => ENNReal.ofReal
    (actual (j t) ω (detector p q j t) G i (Series.margin 1 n) Y))

end SymmetryOrder.Reaction.Joint
