import Unified.CircleElement
import Unified.PeriodSpace

/-!
On a regular arc the chosen logarithms agree with the real logarithms.
Apply the real orthogonal-complement argument using the periods of the
actual labelled returns in this coordinate.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Finset Germs BranchModel LogPeriods Phases ProductParameter

variable {I : Type} [Fintype I] {f : I → ℝ → ℝ} {P : I → Curve} {c b : ℝ}

theorem positive_arc (good : Good P) (hr : Reg P (angle b))
    (hf : ∀ i, AnalyticAt ℝ (f i) b) (hp : ∀ i, 0 < f i b)
    (eq : ∀ i, ∀ᶠ t in 𝓝 b, atPoint (P i) (angle t) (f i t : ℂ) = 0)
    (ec : ∀ᶠ t in 𝓝 b, ∑ i, f i t * Real.log (f i t) = c) :
    ∀ᶠ t in 𝓝 b, ∀ i, f i t = f i b := by
  have cg := (angle_analytic b).continuousAt
  choose L an rt e using fun i => enter (hf i) (hp i) cg (hr i) (eq i)
  have same := eventually_all.mpr e
  have ht : Tendsto angle (𝓝[≠] b) (𝓝[≠] angle b) :=
    tendsto_nhdsWithin_iff.mpr ⟨cg.continuousWithinAt,angle_separate b _⟩
  let l := logs L (angle b)
  have o : Origin P (angle b) l := ⟨good,hr,fun i => (rt i).self_of_nhds⟩
  have el : Element P (angle b) l L := ⟨an,rfl,rt⟩
  have eh : ∀ᶠ z in 𝓝 (angle b), entropy L z = (c:ℂ) := by
    apply ProductParameter.extend ht (entropy_hol an) analyticAt_const
    filter_upwards [same,ec] with t h et
    unfold entropy
    rw [← et,Complex.ofReal_sum]
    exact sum_congr rfl fun i _ => by rw [(h i).2,(h i).1,Complex.ofReal_mul]
  have pos : ∀ᶠ t in 𝓝 b, ∀ i, 0 < f i t := eventually_all.mpr fun i =>
    (hf i).continuousAt.eventually (lt_mem_nhds (hp i))
  have near := positive_points o el eh hp (fun i => (same.self_of_nhds i).2)
  filter_upwards [same,pos,cg.eventually near] with t ht pt et
  exact et _ pt (fun i => (ht i).2)

end Unified.Monodromy
