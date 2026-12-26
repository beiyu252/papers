import SymmetryOrder.Gravity.FixedGeometry
import SymmetryOrder.Gravity.Boundaries

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Real-valued energy, from a local density test and measured large scales

A finite gravitating energy implies separately finite inertia and binding.
Only then do we subtract them. In particular the real mass formula cannot
mistake an indeterminate difference of two infinities for a zero mass.
-/

open Real
variable {G : ℝ}
namespace Data
variable (D : Data G)

theorem nonempty_iff :
    0 < D.energy ↔ ∃ ξ > 0, 0 < D.ρ (D.x ξ) := by
  constructor
  · intro h
    by_contra! hz
    have he : D.energy = 0 := by
      unfold energy sphereIntegral
      refine Eq.trans (lintegral_congr_ae (g := fun _ => 0) ?_) (by simp)
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with ξ hξ
      rw [le_antisymm (hz ξ hξ) (D.matter _ (D.x_pos hξ)),mul_zero,mul_zero,
        ENNReal.ofReal_zero]
    exact h.ne' he
  · rintro ⟨ξ,hξ,hρ⟩
    by_contra! he
    have energy : D.spatial.cluster.energy ≤ 0 := by
      rwa [← D.spatial.energy_identity,← D.massEnergy_eq,← D.energy_eq]
    have vanish : D.spatial.enclosed ∘ D.x =ᶠ[𝓝 ξ] fun _ => 0 := by
      filter_upwards [lt_mem_nhds hξ] with y hy
      have h := (D.x_pos hy).le
      have hz := le_antisymm ((D.spatial.cluster.mass_le_energy _ h).trans energy) bot_le
      exact le_antisymm (ENNReal.ofReal_eq_zero.mp hz) (D.spatial.cluster.mass_nn h)
    have h := ((D.eq20 hξ).2.2.2.2.congr_of_eventuallyEq vanish.symm).unique
      (hasDerivAt_const ξ 0)
    have := D.r_pos hξ
    have := D.increasing _ (D.x_pos hξ)
    exact (show 0 < 4*π*D.r ξ^2*D.q (D.x ξ)*D.ρ (D.x ξ) by positivity).ne' h

theorem inertia_bound : D.inertia ≤ ENNReal.ofReal 2 * D.energy := by
  rw [D.inertia_eq,D.energy_eq]
  change integralPlus D.properRate ≤
    ENNReal.ofReal 2 * integralPlus (fun x => D.q x*D.properRate x)
  rw [← integralPlus_const (f := fun x => 2*(D.q x*D.properRate x))
    (by norm_num : (0:ℝ) ≤ 2) (fun _ _ => rfl)]
  apply integralPlus_mono
  intro x hx
  have h : 1/2 < D.q x := by
    change 1/2 < D.spatial.q x
    rw [← D.spatial.q_eq hx]; exact D.spatial.cluster.q_lo hx
  nlinarith [D.local_positive hx]

theorem finite_account (hf : D.energy ≠ ∞) :
    D.inertia ≠ ∞ ∧ D.correction ≠ ∞ ∧
    D.energy.toReal = D.inertia.toReal - D.correction.toReal := by
  have hi := (D.inertia_bound.trans_lt (ENNReal.mul_lt_top ENNReal.ofReal_lt_top
    (lt_top_iff_ne_top.mpr hf))).ne
  have he := D.balance
  have hb := (ENNReal.add_ne_top.mp (he.symm ▸ hi)).2
  exact ⟨hi,hb,by rw [← he,ENNReal.toReal_add hf hb,add_sub_cancel_right]⟩

theorem finite_station (hf : D.energy ≠ ∞) (P : Apparatus G) (l : ℝ → ℝ)
    (hl : ∀ᶠ ξ in atTop, D.station P ξ (l ξ)) :
    Tendsto l atTop (𝓝 D.energy.toReal) := by
  apply ((ENNReal.tendsto_toReal hf).comp (D.station_limit P hl)).congr'
  filter_upwards [hl,eventually_gt_atTop (0:ℝ)] with ξ hξ hp
  have hn : 0 ≤ l ξ := by
    rw [(D.station_iff P hp).mp hξ];exact D.spatial.cluster.mass_nn (D.x_pos hp).le
  exact ENNReal.toReal_ofReal hn

end Data

end Radial

end SymmetryOrder

end
