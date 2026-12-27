import SymmetryOrder.Kasner.Bounds

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Kasner.Powers

/-!
# No endpoint singularity is treated as a regular measurement

These limits concern time, not spatial infinity. Every individual
positive time has a finite, strictly positive energy.
-/

variable (P : Powers) {G : ℝ} (hg : 0 < G)
include hg

theorem late : Tendsto (P.energy G) atTop (𝓝 0) := by
  have h : Tendsto (fun t : ℝ => P.energy G 1 / t^P.decay) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_rpow_atTop P.decay_pos)
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds h
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    exact (P.positive_energy hg hx).le
  · filter_upwards [eventually_ge_atTop (1:ℝ)] with x hx
    have e := P.upper hg one_pos hx
    rw [one_rpow,mul_one] at e
    exact (le_div_iff₀ (rpow_pos_of_pos (one_pos.trans_le hx) _)).mpr e

theorem early : Tendsto (P.energy G) (𝓝[>] 0) atTop := by
  have h : Tendsto (fun t : ℝ => P.energy G 1 * (t⁻¹)^P.decay) (𝓝[>] 0) atTop :=
    Tendsto.const_mul_atTop (P.positive_energy hg one_pos)
      ((tendsto_rpow_atTop P.decay_pos).comp tendsto_inv_nhdsGT_zero)
  refine tendsto_atTop_mono' _ ?_ h
  filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (gt_mem_nhds one_pos)]
    with x hx hex
  have e := P.upper hg hx (le_of_lt hex)
  rw [one_rpow,mul_one] at e
  change P.energy G 1 * (x⁻¹)^P.decay ≤ P.energy G x
  rw [Real.inv_rpow (le_of_lt hx),← div_eq_mul_inv]
  exact (div_le_iff₀ (rpow_pos_of_pos hx _)).mpr e

end SymmetryOrder.Kasner.Powers
