import SymmetryOrder.Intrinsic.ReadSpectral
import SymmetryOrder.Intrinsic.Cells

noncomputable section

open Real MeasureTheory Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic

namespace Series

theorem step {L x : ℝ} (hL : 0 < L) (h : 0 ≤ x) (u : x ≤ L^2) (n : ℕ) :
    trial L n x ≤ trial L (n+1) x := by
  obtain ⟨a,b,_⟩ := bounded hL h u n
  rw [trial_step]
  exact le_add_of_nonneg_right (mul_nonneg (by positivity)
    (sub_nonneg.mpr ((pow_le_pow_left₀ a b 2).trans_eq (sq_sqrt h))))

theorem advance {A : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    {L k : ℝ} {z : A} (b : k^2 • (1:A) ≤ z) (h : IsSelfAdjoint z) (hL : 0 < L)
    (t : ‖z‖ ≤ L^2) (n : ℕ) : poly L z n ≤ poly L z (n+1) := by
  rw [polynomial h,polynomial h]
  apply (cfc_le_iff _ _ z (continuous L n).continuousOn (continuous L (n+1)).continuousOn h).mpr
  intro x hx
  have w := limits b h t x hx
  exact step hL ((sq_nonneg k).trans w.1) w.2 n

end Series

namespace Operator

open Directional Prediction Rate
open Directional.Axes (Six)

/-!
# Recovering the total without any global bound

The finite settings are clipped at zero before integration.
Dynamic ranges L(x) may vary without a uniform spatial bound.
-/

variable {A E : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [AddCommGroup E] [Module ℝ E] (ω : State A) (P : Experiment E)
    {G i k : ℝ} (hk : 0 ≤ k) (hg : 0 < G) (hi : 0 < i) (law : ∀ H c, gain P H c = i)

include hg hi law

theorem increasing {L : ℝ} (B : Six (selfAdjoint A)) (hL : 0 < L) (u : ‖load k B‖ ≤ L^2) :
    Monotone (estimate ω P G i hk B L) := by
  apply monotone_nat_of_le_succ
  intro n
  have e := Series.advance (baseline hk B) (symmetric_load hk B) hL u n
  have s := positive ω (sub_nonneg.mpr e)
  rw [map_sub] at s
  rw [estimate,estimate,transfer ω P hi law,transfer ω P hi law]
  exact div_le_div_of_nonneg_right (sub_le_sub (sub_nonneg.mp s) (le_refl k)) (by positivity)

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (F : X → Six (selfAdjoint A)) (L : X → ℝ)

def stage (G i : ℝ) (hk : 0 ≤ k) (n : ℕ) (x : X) :=
  ENNReal.ofReal (estimate ω P G i hk (F x) (L x) n)

theorem exhaust (hL : ∀ x, 0 < L x) (b : ∀ x, ‖load k (F x)‖ ≤ L x^2)
    (m : ∀ n, Measurable (stage ω P F L G i hk n))
    {μ : Measure X} {ν : Measure Y} {u : Y → X} (hu : Measurable u) (v : covers ν u μ)
    {d : Register Y} (hd : Cells ν d) :
    (⨆ n, d (stage ω P F L G i hk n ∘ u)) =
      bulk μ (fun x => ENNReal.ofReal (density ω G k (F x))) := by
  let W := stage ω P F L G i hk
  have l : Monotone W := fun _ _ h x => ENNReal.ofReal_le_ofReal
    (increasing ω P hk hg hi law (F x) (hL x) (b x) h)
  have eq (x : X) : (⨆ n, W n x) = ENNReal.ofReal (density ω G k (F x)) := by
    have p := converges ω P hk (F x) hg hi law (hL x) (b x)
    have j : Monotone (fun n => W n x) := fun _ _ h => l h x
    exact tendsto_nhds_unique (tendsto_atTop_iSup j) (ENNReal.tendsto_ofReal p)
  calc
    _ = ⨆ n, bulk μ (W n) := iSup_congr fun n => scan hu v hd (m n)
    _ = bulk μ (fun x => ⨆ n, W n x) := ((valid μ).limit W m l).symm
    _ = _ := congrArg (bulk μ) (funext eq)

end Operator
end SymmetryOrder.Intrinsic
