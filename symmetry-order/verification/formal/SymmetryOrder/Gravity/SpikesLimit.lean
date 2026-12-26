import SymmetryOrder.Gravity.Spikes

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Two explicit subsequences of the same smooth, finite-mass cluster -/

namespace Shell.Spike

def centers (j : ℕ) := middle j^3
def gaps (j : ℕ) := (9*R j)^3

lemma cube_radius {r : ℝ} (h : 0 < r) : radius (r^3) = r :=
  (show Odd 3 by decide).pow_injective (radius_cube (pow_nonneg h.le _))

lemma mid_pos (j : ℕ) : 0 < middle j := add_pos (rpos _) (half_pos (wpos _))
theorem middle_limit : Tendsto middle atTop atTop :=
  tendsto_atTop_mono (fun j => le_add_of_nonneg_right (half_pos (wpos j)).le)
    (show Tendsto R atTop atTop from exampleTower.infty)
theorem centers_limit : Tendsto centers atTop atTop :=
  (tendsto_pow_atTop (by decide : 3 ≠ 0)).comp middle_limit
theorem gaps_limit : Tendsto gaps atTop atTop :=
  (tendsto_pow_atTop (by decide : 3 ≠ 0)).comp
    ((show Tendsto R atTop atTop from exampleTower.infty).const_mul_atTop (by norm_num))

theorem ratio : Tendsto (fun j => R j/middle j) atTop (𝓝 1) := by
  have h : Tendsto (fun j => (1:ℝ)/middle j) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop middle_limit
  have ht := (tendsto_const_nhds (x := (1:ℝ))).sub h
  rw [sub_zero] at ht
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le ht tendsto_const_nhds ?_ ?_
  · intro j
    rw [sub_le_iff_le_add,← add_div,le_div_iff₀ (mid_pos _)]
    unfold middle
    linarith [w_le j]
  · intro j
    rw [div_le_iff₀ (mid_pos _)]
    unfold middle
    linarith [wpos j]

theorem density_centers :
    Tendsto (fun j => exampleTower.cluster.p (centers j)) atTop (𝓝 (1/24)) := by
  have h := (ratio.pow 2).div_const 24
  norm_num at h
  apply h.congr
  intro j
  change (R j/middle j)^2/24 = deriv exampleTower.f (radius (middle j^3))/
    (48*radius (middle j^3)^2)
  rw [cube_radius (mid_pos _),midpoint_rate]
  ring

theorem density_gaps (j : ℕ) : exampleTower.cluster.p (gaps j) = 0 := by
  change deriv exampleTower.f (radius (gaps j))/(48*radius (gaps j)^2) = 0
  rw [gaps,cube_radius (by have := rpos j;positivity),between,zero_div]

lemma b_limit {z : ℕ → ℝ} {l : ℝ} (hz : Tendsto z atTop atTop)
    (hp : Tendsto (fun j => exampleTower.cluster.p (z j)) atTop (𝓝 l)) :
    Tendsto (fun j => |exampleTower.cluster.B (z j)|) atTop (𝓝 |√2*(0-l)|) := by
  have hm := (mass_limit.comp hz).div_atTop hz
  simpa only [Cluster.B,Function.comp_apply,mul_one] using
    ((hm.sub hp).const_mul (√2)).abs

theorem subsequences :
    Tendsto (fun j => exampleTower.cluster.A (centers j)) atTop (𝓝 (1/12)) ∧
    Tendsto (fun j => |exampleTower.cluster.B (centers j)|) atTop (𝓝 (√2/24)) ∧
    (∀ j, exampleTower.cluster.A (gaps j) = 0) ∧ Tendsto (fun j => |exampleTower.cluster.B (gaps j)|) atTop (𝓝 0) := by
  refine ⟨?_,?_,?_,?_⟩
  · have h := density_centers.const_mul 2
    norm_num at h
    simpa only [Cluster.A,mul_one] using h
  · have h := b_limit centers_limit density_centers
    rw [show |√2*(0-1/24)| = √2/24 by
      rw [abs_of_nonpos (by have := Real.sqrt_nonneg 2; linarith)]; ring] at h
    exact h
  · intro j; rw [Cluster.A,density_gaps,mul_zero]
  · simpa using b_limit gaps_limit
      (tendsto_const_nhds.congr (fun j => (density_gaps j).symm))

theorem no_pointwise_limit :
    (¬ ∃ l, Tendsto exampleTower.cluster.A atTop (𝓝 l)) ∧
    (¬ ∃ l, Tendsto (fun x => |exampleTower.cluster.B x|) atTop (𝓝 l)) := by
  obtain ⟨ha,hb,hc,hd⟩ := subsequences
  constructor
  · rintro ⟨l,hl⟩
    have h1 := tendsto_nhds_unique (hl.comp centers_limit) ha
    have h2 := tendsto_nhds_unique (hl.comp gaps_limit)
      (tendsto_const_nhds.congr (fun j => (hc j).symm))
    linarith
  · rintro ⟨l,hl⟩
    have h1 := tendsto_nhds_unique (hl.comp centers_limit) hb
    have h2 := tendsto_nhds_unique (hl.comp gaps_limit) hd
    linarith [Real.sqrt_pos.mpr (by norm_num : (0:ℝ) < 2)]

end Shell.Spike

end SymmetryOrder.Radial

end
