import SymmetryOrder.Intrinsic.Weighting

noncomputable section

open Real MeasureTheory Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Directional Rate
open Directional.Axes (Six)

/-!
# Monotone reconstruction with a noncommuting volume element
-/

variable {A E : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [AddCommGroup E] [Module ℝ E] (ω : State A) (P : Experiment E)
    {G k i : ℝ} (hg : 0 < G) (hk : 0 ≤ k) (hi : 0 < i) (law : ∀ H c, gain P H c = i)

include hg hi law

theorem local_limit (D : A) (B : Six (selfAdjoint A)) {L : ℝ}
    (hL : 0 < L) (u : ‖load k B‖ ≤ L^2) :
    Monotone (display ω P D G i hk B L) ∧
    Tendsto (display ω P D G i hk B L) atTop (𝓝 (localMass ω D G k B)) := by
  constructor
  · apply monotone_nat_of_le_succ
    intro n
    have h := monotone ω D (Series.advance (baseline hk B) (symmetric_load hk B) hL u n)
    rw [decoded ω P D hk B hi law,decoded ω P D hk B hi law]
    exact div_le_div_of_nonneg_right (sub_le_sub h le_rfl) (by positivity)
  have a := ((Series.vanishes L).mul_const (weight ω D)).div_const (8*π*G)
  rw [zero_mul,zero_div] at a
  have r := error ω P D hg hk B hi law hL u
  have e := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds a
    (fun n => (r n).1) (fun n => (r n).2)
  simpa only [sub_zero,sub_sub_cancel] using (tendsto_const_nhds
    (x := localMass ω D G k B)).sub e

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (D : X → A) (F : X → Six (selfAdjoint A)) (L : X → ℝ)

def wireAt (G i : ℝ) (hk : 0 ≤ k) (n : ℕ) (x : X) :=
  ENNReal.ofReal (display ω P (D x) G i hk (F x) (L x) n)

def quantumTotal (μ : Measure X) (G k : ℝ) :=
  bulk μ (fun x => ENNReal.ofReal (localMass ω (D x) G k (F x)))

theorem integrate (hL : ∀ x, 0 < L x) (b : ∀ x, ‖load k (F x)‖ ≤ L x^2)
    (m : ∀ n, Measurable (wireAt ω P D F L G i hk n))
    {μ : Measure X} {ν : Measure Y} {u : Y → X} (hu : Measurable u) (v : covers ν u μ)
    {d : Register Y} (hd : Cells ν d) :
    (⨆ n, d (wireAt ω P D F L G i hk n ∘ u)) = quantumTotal ω D F μ G k := by
  let W := wireAt ω P D F L G i hk
  have a x := local_limit ω P hg hk hi law (D x) (F x) (hL x) (b x)
  have l : Monotone W := fun _ _ h x => ENNReal.ofReal_le_ofReal ((a x).1 h)
  have e (x : X) : (⨆ n, W n x) = ENNReal.ofReal (localMass ω (D x) G k (F x)) := by
    have j : Monotone (fun n => W n x) := fun _ _ h => l h x
    exact tendsto_nhds_unique (tendsto_atTop_iSup j) (ENNReal.tendsto_ofReal (a x).2)
  calc
    _ = ⨆ n, bulk μ (W n) := iSup_congr fun n => scan hu v hd (m n)
    _ = bulk μ (fun x => ⨆ n, W n x) := ((valid μ).limit W m l).symm
    _ = _ := congrArg (bulk μ) (funext e)

end SymmetryOrder.Intrinsic.Operator
