import SymmetryOrder.Intrinsic.Reach

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Rate Directional
open Directional.Axes (Six)

/-!
# One sequence, all preparations

The chosen slice approximants are independent of the state. Their
decoded gains are shifted down by the certified approximation error.
No monotonicity of these approximants is assumed.
-/

variable {A B E : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [AddCommGroup E] [Module ℝ E] (j : B →⋆ₐ[ℝ] A)
    [po : PartialOrder A] [so : StarOrderedRing A] (ω : State A) (P : Experiment E)
    (D : A) {k i G L : ℝ} (hk : 0 ≤ k) (F : Six (selfAdjoint A))

def close (D : A) (hk : 0 ≤ k) (F : Six (selfAdjoint A)) (L : ℝ) (z : ℕ → selfAdjoint B) :=
  ∀ n, ‖j (z n:B) - (target D hk F L n:A)‖ ≤ Series.margin 1 n

theorem possible (h : j.range.topologicalClosure = ⊤) (L : ℝ) :
    ∃ z, close j D hk F L z := by
  have p (n : ℕ) : 0 < Series.margin 1 n := by unfold Series.margin; positivity
  choose z b using fun n => reachable j h (target D hk F L n) (p n)
  exact ⟨z,b⟩

variable (hg : 0 < G) (hi : 0 < i) (law : ∀ H c, gain P H c = i)
    (hL : 0 < L) (u : ‖load k F‖ ≤ L^2) {z : ℕ → selfAdjoint B} (a : close j D hk F L z)

include hg hi law hL u a

theorem certificate (n : ℕ) :
    localMass ω D G k F - actual j ω P G i (Series.margin 1 n) (z n) ∈
      Icc 0 ((Series.margin L n*weight ω D + 2*Series.margin 1 n)/(8*π*G)) := by
  have e := error ω P D hg hk F hi law hL u n
  rw [displayed ω P D hk hi law] at e
  have r := range_test j ω P hg hi law (a n)
  rw [add_div]
  exact ⟨by linarith only [e.1,r.1],by linarith only [e.2,r.2]⟩

theorem measured_limit :
    Tendsto (fun n => actual j ω P G i (Series.margin 1 n) (z n)) atTop
      (𝓝 (localMass ω D G k F)) := by
  have t := (((Series.vanishes L).mul_const (weight ω D)).add
    ((Series.vanishes 1).const_mul 2)).div_const (8*π*G)
  rw [zero_mul,mul_zero,add_zero,zero_div] at t
  have r := certificate j ω P D hk F hg hi law hL u a
  have e := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds t
    (fun n => (r n).1) (fun n => (r n).2)
  simpa only [sub_zero,sub_sub_cancel] using (tendsto_const_nhds
    (x := localMass ω D G k F)).sub e

end SymmetryOrder.Intrinsic.Operator
