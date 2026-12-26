import SymmetryOrder.Gravity.MetricRealization
import SymmetryOrder.Gravity.EnergyObstructions

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# The finite cluster of Appendix A.1 and counterexample (28) as metrics

Both examples have central lapse one. The parameter a is arbitrary.
The curve and the measured mass use exactly the definitions in the
metric-level gravitational theorem.
-/

open Real
variable {G a : ℝ} (ha : 0 < a) (hg : 0 < G)

namespace Plummer

def centralProfile : (sample ha hg).Profile where
  b r := 1 / (16*a^2*(1+(r/a)^2)*√(1+(r/a)^2))
  cont := by
    apply continuous_const.div
    · fun_prop
    intro r
    positivity
  match_q := by
    intro z hz
    change 1 - (star.inUnits ha hg).q z ^ 2 = _
    rw [Cluster.q_sq _ hz,Cluster.compact_scale ha hg _ hz.le]
    have hu : star.u (z/a^3) = radius (z/a^3)^2 /
        (16*v (z/a^3)*√(v (z/a^3))) :=
      u_expression (div_pos hz (pow_pos ha _)).le
    rw [hu,v,radius_rescale ha hz.le]
    field_simp
    ring

include ha hg in
theorem finite_metric :
    let A := (centralProfile ha hg).clock
    (∀ t, (A.sample t).g.N t 0 = 1) ∧ EinsteinInput.conserved A.sample 0 ∧
    Cluster.tailBound (A.sample 0).sum ∧
    (∀ t, (A.sample t).reports (a/(16*G)) ∧ 0 < (A.sample t).binding ∧
      (A.sample t).inertia < ∞ ∧
      a/(16*G) = (A.sample t).inertia.toReal - (A.sample t).binding.toReal) ∧
    (∃! M : ℝ, 0 < M ∧ ∀ t, (A.sample t).reports M) := by
  let A := (centralProfile ha hg).clock
  have hp : 0 < a/(16*G) := by positivity
  obtain ⟨hM,hb,_⟩ := finite hg ha
  have h (t : ℝ) : (A.sample t).reports (a/(16*G)) := by
    rw [A.reports_eq,Data.reports_iff]
    exact ⟨hp.le,(((sample ha hg).assigned_iff _).mp hM).symm⟩
  obtain ⟨_,_,hc,_,_,hm⟩ := EinsteinInput.gravitational_energy A.sample 0 A.fixed
  have hu : ∃! M : ℝ, ∀ t, (A.sample t).reports M := by
    refine ⟨_,h,?_⟩
    intro M h'
    obtain ⟨hn,he,_⟩ := hm 0 M (h' 0)
    rw [(hm 0 _ (h 0)).2.1] at he
    exact (ENNReal.ofReal_eq_ofReal_iff hp.le hn).mp he |>.symm
  refine ⟨fun _ => A.central,A.fixed,hc.mp hu,fun t => ?_,?_⟩
  · have hv := hm t _ (h t)
    exact ⟨h t,by rw [A.binding_eq]; exact hb.1,lt_top_iff_ne_top.mpr hv.2.2.2.1,
      hv.2.2.2.2.2.1⟩
  exact ⟨_,⟨hp,h⟩,fun _ h' => hu.unique h'.2 h⟩

end Plummer

namespace LogStar

def centralProfile : (sample ha hg).Profile where
  b r := 1 / (16*a^2*(1+(r/a)^2)*ell (r/a))
  cont := by
    have he : Continuous ell := continuous_const.add
      ((continuous_const.add (continuous_id.pow 2)).log fun r => by simp; positivity)
    apply continuous_const.div
    · exact ((continuous_const.mul
        (continuous_const.add ((continuous_id.div_const a).pow _))).mul
        (he.comp (continuous_id.div_const a)))
    intro r
    have := ell_pos (r/a)
    positivity
  match_q := by
    intro z hz
    change 1 - (star.inUnits ha hg).q z ^ 2 = _
    rw [Cluster.q_sq _ hz,Cluster.compact_scale ha hg _ hz.le,u_formula
      (div_pos hz (pow_pos ha _)).le,Z,L,radius_rescale ha hz.le,ell]
    have := ell_pos (radius z/a)
    unfold ell at this
    field_simp
    ring

include ha hg in
theorem infinite_metric :
    let A := (centralProfile ha hg).clock
    (∀ t, (A.sample t).g.N t 0 = 1) ∧ EinsteinInput.conserved A.sample 0 ∧
    (∀ t ξ, 0 < ξ → 0 < (A.sample t).ρ ξ) ∧
    (∃ B : ℝ≥0∞, B < ∞ ∧ ∀ t s, 0 < s → (A.sample t).sum s ≤ B) ∧
    (¬ Cluster.tailBound (A.sample 0).sum) ∧
    ∀ t, (A.sample t).energy = ∞ ∧
      Tendsto (estimate G (A.sample t).sum) atTop (𝓝 ∞) ∧
      ¬ ∃ M : ℝ, (A.sample t).reports M := by
  let A := (centralProfile ha hg).clock
  let D := sample ha hg
  obtain ⟨_,hn,_,hf,_,hb,hi,_,hr⟩ := proposition5 hg ha
  have he : D.energy = ∞ := ((D.assigned_iff _).mp hi).symm
  have hB : logIntegral D.totalRecord < ∞ := by
    rw [D.log_record,ENNReal.add_lt_top]
    exact ⟨hf,hb⟩
  have hK : 0 < kappa := by unfold kappa; positivity
  refine ⟨fun _ => A.central,A.fixed,fun _ => hn,⟨_,ENNReal.div_lt_top hB.ne
    (ENNReal.ofReal_pos.mpr hK).ne',fun t s hs => ?_⟩,?_,?_⟩
  · rw [A.sum_eq]
    exact D.signal_bound hs
  · rw [A.sum_eq,← D.tests.2.2.1,he]
    simp
  intro t
  rw [A.energy_eq,A.sum_eq]
  refine ⟨he,he ▸ D.theorem4.2.2.2.1,?_⟩
  rintro ⟨M,hm⟩
  exact hr ⟨M,(A.reports_eq t M).mp hm⟩

end LogStar

end Radial

end SymmetryOrder

end
