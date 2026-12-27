import SymmetryOrder.Directional.Torus
import SymmetryOrder.Rate.TimeSlice

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Branch

open Prediction Rate

/-!
# A measurable obstruction rather than a missing energy definition

The release time parametrizes distinct solutions of the *same*
equations. It is not a datum on the pre-release slice.
-/

theorem steep (L δ : ℝ) (hδ : 0 < δ) :
    ∃ x ∈ Set.Ioo (0:ℝ) δ, L * x < |deriv V x - deriv V 0| := by
  let g := fun y : ℝ => L*y^2 - 12*shift (y^4)*y - 12
  have hc : Continuous shift := continuous_iff_continuousAt.mpr fun x => (d_shift x).continuousAt
  have cg : Continuous g :=
    ((continuous_const.mul (continuous_id.pow 2)).sub
      ((continuous_const.mul (hc.comp (continuous_id.pow 4))).mul continuous_id)).sub continuous_const
  have he : ∀ᶠ y in 𝓝[>] (0:ℝ), g y < 0 :=
    (cg.continuousWithinAt (s := Ioi 0) (x := 0)).eventually
      (gt_mem_nhds (by norm_num [g] : g 0 < 0))
  have hl : ∀ᶠ y in 𝓝[>] (0:ℝ), y^4 < δ :=
    ((continuous_id.pow 4).continuousWithinAt (s := Ioi (0:ℝ)) (x := 0)).eventually
      (gt_mem_nhds (by norm_num [hδ] : (0:ℝ)^4 < δ))
  have hp : ∀ᶠ y in 𝓝[>] (0:ℝ), 0 < y := self_mem_nhdsWithin
  obtain ⟨y,hy,hk,hm⟩ := (hp.and (he.and hl)).exists
  refine ⟨y^4,⟨pow_pos hy _,hm⟩,?_⟩
  rw [(dV _).deriv,(dV _).deriv,force,force,read_fourth hy.le,inactive le_rfl]
  apply lt_of_lt_of_le _ (neg_le_abs _)
  have h := mul_neg_of_neg_of_pos hk (pow_pos hy 2)
  unfold g at h
  linarith only [h]

def past (s b : ℝ) := fun t : Set.Iic s => data t b

theorem identical {s b c : ℝ} (hs : s ≤ b) (hb : b ≤ c) : past s b = past s c := by
  funext t
  exact (waiting (t.property.trans hs)).trans (waiting ((t.property.trans hs).trans hb)).symm

theorem loss {s b c : ℝ} (hs : s ≤ b) (h : b < c) (x y : ℝ) :
    let P := observe (Point.atPoint (data c b)) (Point.atPoint (data c c))
    let Q := observe (Point.atPoint (past s b)) (Point.atPoint (past s c))
    P.even x + P.odd x = 1/2 ∧ Q.even y + Q.odd y = 0 := by
  dsimp only
  rw [Experiment.panel,Experiment.panel]
  change Point.index (data c b) (data c c) / 2 = _ ∧
    Point.index (past s b) (past s c) / 2 = _
  rw [Point.distinct (branching h).2.2.2,identical hs h.le,Point.same,zero_div]
  exact ⟨rfl,rfl⟩

end SymmetryOrder.Directional.Branch
