import SymmetryOrder.Gravity.Angle
import SymmetryOrder.Gravity.EnergyCases

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-! # Examples A.1 and A.2 as field data, in arbitrary units -/

open Real

variable {a G : ℝ} (ha : 0 < a) (hg : 0 < G)

namespace Cluster

theorem data_local {g : ℝ} (C : Cluster g) (h : ContinuousOn C.u (Ici 0)) :
    (C.data h).localEnergy = integralPlus (fun x => C.weight x * C.p x) := by
  apply integralPlus_congr
  intro x _
  change (4*π/3)*(C.q x)⁻¹*(3*C.p x/(4*π)) = (C.q x)⁻¹*C.p x
  field_simp

include ha hg in
theorem local_scale (C : Cluster 1) (h : ContinuousOn C.u (Ici 0)) :
    ((C.inUnits ha hg).data (C.regular_scale ha hg h)).localEnergy =
      ENNReal.ofReal (a/G)*(C.data h).localEnergy := by
  rw [data_local,data_local,integralPlus,integralPlus,positive_axis (pow_pos ha 3),
    ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with y hy
  rw [(C.rescaled ha hg hy).1,← ENNReal.ofReal_mul (pow_pos ha 3).le,
    ← ENNReal.ofReal_mul (div_pos ha hg).le]
  congr 1
  simp only [inUnits,mul_div_cancel_left₀ _ (pow_ne_zero 3 ha.ne')]
  field_simp

end Cluster

namespace Plummer

def sample := (star.inUnits ha hg).data (star.regular_scale ha hg regular)

include ha hg

theorem proper_integral :
    (sample ha hg).localEnergy = ENNReal.ofReal (a/(16*G)*ratio) := by
  rw [sample,star.local_scale ha hg regular,star.data_local regular]
  change ENNReal.ofReal (a/G)*integralPlus (fun x => star.weight x*p x) = _
  rw [normalized_integral,← ENNReal.ofReal_mul (div_pos ha hg).le]
  congr 1
  ring

theorem binding_positive :
    (sample ha hg).massEnergy = ENNReal.ofReal (a/(16*G)) ∧
    0 < (sample ha hg).binding ∧ (sample ha hg).localEnergy < ∞ := by
  have e : (sample ha hg).massEnergy = ENNReal.ofReal (a/(16*G)) :=
    ((star.inUnits ha hg).data_energy _).trans (mass ha hg)
  have hh : (sample ha hg).massEnergy < (sample ha hg).localEnergy := by
    have hp := zero_lt_one.trans excess
    rw [e,proper_integral ha hg]
    exact (ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr
      (lt_mul_of_one_lt_right (by positivity) excess)
  rw [← (sample ha hg).accounting] at hh
  refine ⟨e,pos_of_ne_zero (fun h => ?_),by rw [proper_integral ha hg];exact ENNReal.ofReal_lt_top⟩
  rw [h,add_zero] at hh
  exact (lt_irrefl _ hh)

theorem both_limits :
    let D := sample ha hg
    let M := ENNReal.ofReal (a/(16*G))
    Tendsto (estimate G (D.spatial.order D.J)) atTop (𝓝 M) ∧
    Tendsto (estimate G D.reading) atTop (𝓝 M) := by
  let h := star.inUnits ha hg
  have hm := (binding_positive ha hg).1
  have ho : (sample ha hg).spatial.order (sample ha hg).J = h.DO :=
    (h.data_channels (star.regular_scale ha hg regular)).2
  dsimp only
  rw [ho,← hm]
  refine ⟨?_,(sample ha hg).recovery⟩
  rw [sample,Cluster.data_energy]
  exact h.recover_order

end Plummer

namespace LogStar

def sample := (star.inUnits ha hg).data (star.regular_scale ha hg regular)

include ha hg

theorem arbitrary_units :
    let D := sample ha hg
    History.law (fun _ : ℝ => D) 0 ∧
    0 < logIntegral (D.spatial.symmetry D.J) ∧ logIntegral (D.spatial.symmetry D.J) < ∞ ∧
    0 < logIntegral (D.spatial.order D.J) ∧ logIntegral (D.spatial.order D.J) < ∞ ∧
    D.massEnergy = ∞ ∧ Tendsto (estimate G D.reading) atTop (𝓝 ∞) := by
  let C := star.inUnits ha hg
  have h := C.data_channels (star.regular_scale ha hg regular)
  have hi : (sample ha hg).massEnergy = ∞ := by
    rw [sample,Cluster.data_energy,star.energy_scale ha hg,infinite_energy,
      ENNReal.mul_top (ENNReal.ofReal_ne_zero_iff.mpr (div_pos ha hg))]
  have hr := (sample ha hg).recovery
  rw [hi] at hr
  obtain ⟨h₁,h₂,h₃,h₄,_⟩ := finite_information_infinite_energy
  have hs : (sample ha hg).spatial.symmetry (sample ha hg).J = (star.inUnits ha hg).DS := h.1
  have ho : (sample ha hg).spatial.order (sample ha hg).J = (star.inUnits ha hg).DO := h.2
  dsimp only
  rw [hs,ho,(star.log_invariant ha hg).1,(star.log_invariant ha hg).2]
  exact ⟨fun _ _ _ => rfl,h₁,lt_top_iff_ne_top.mpr h₂,h₃,lt_top_iff_ne_top.mpr h₄,hi,hr⟩

theorem dimensional_mass {r : ℝ} (hr : 0 < r) :
    (star.inUnits ha hg).m (r^3) = a/(16*G) * ((r/a)*zeta (r/a)) / ell (r/a) := by
  change a/G*m (r^3/a^3) = _
  have hp := div_pos hr ha
  rw [← div_pow,mass_expression (pow_pos hp 3),Z,L,radius_of_cube hp.le]
  change a/G * ((r/a)*zeta (r/a)/(16*ell (r/a))) = _
  ring

theorem dimensional_asymptotic :
    Tendsto (fun r => (star.inUnits ha hg).m (r^3) * (32*G*log (r/a)) / r)
      atTop (𝓝 1) := by
  have h1 : Tendsto (fun r : ℝ => (r/a)^3) atTop atTop :=
    (tendsto_pow_atTop (by decide : 3 ≠ 0)).comp (tendsto_id.atTop_div_const ha)
  apply (mass_asymptotic.comp h1).congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with r hr
  simp only [Function.comp_apply,radius_of_cube (div_pos hr ha).le]
  change m ((r/a)^3) * (32*log (r/a)) / (r/a) =
    (a/G*m (r^3/a^3)) * (32*G*log (r/a)) / r
  rw [← div_pow]
  field_simp

end LogStar

end Radial

end SymmetryOrder

end
