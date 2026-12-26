import SymmetryOrder.Gravity.FiniteEnergy

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Two-sided constraints on the unresolved signal at different sensitivities

For 0 < s ≤ t, the volume-scaled signal s³ D(s) is nondecreasing
and D(s)/s is nonincreasing. Neither claim needs a finite mass. No
pointwise decay, tail exponent or integrability assumption is used.
-/

open Real

lemma response_scales {s t : ℝ} (hs : 0 < s) (hst : s ≤ t) (a : ℝ) :
    phi (s^2*a) ≤ phi (t^2*a) ∧
    s^4*phi (t^2*a) ≤ t^4*phi (s^2*a) := by
  have hp : 0 ≤ (t^2*a)^2-(s^2*a)^2 := by
    rw [mul_pow,mul_pow,← pow_mul,← pow_mul,← sub_mul]
    exact mul_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hs.le hst _)) (sq_nonneg _)
  constructor
  · unfold phi; field_simp; linarith
  · unfold phi; field_simp
    linarith only [mul_nonneg (by positivity : 0 ≤ t^4*a^2) hp]

lemma local_scales {s t : ℝ} (hs : 0 < s) (hst : s ≤ t) (K : Spatial.M) :
    let f := fun v => Spatial.sq (Spatial.response v K)
    f s ≤ f t ∧ s^4*f t ≤ t^4*f s := by
  have h (v : ℝ) : Spatial.sq (Spatial.response v K) =
      phi (v^2*|Spatial.A K|) + phi (v^2*Spatial.B K) := by
    rw [← Spatial.signal_total,(Spatial.eq18 _ _).1,(Spatial.eq18 _ _).2]
  dsimp only
  obtain ⟨h₁,h₂⟩ := response_scales hs hst |Spatial.A K|
  obtain ⟨h₃,h₄⟩ := response_scales hs hst (Spatial.B K)
  rw [h,h,mul_add,mul_add]
  exact ⟨add_le_add h₁ h₃,add_le_add h₂ h₄⟩

variable {G : ℝ}

namespace Data
variable (D : Data G)

theorem across_scales {s t : ℝ} (hs : 0 < s) (hst : s ≤ t) :
    ENNReal.ofReal (s^3) * D.signalNorm s ≤ ENNReal.ofReal (t^3) * D.signalNorm t ∧
    ENNReal.ofReal s * D.signalNorm t ≤ ENNReal.ofReal t * D.signalNorm s := by
  have ht := hs.trans_le hst
  let K := fun ξ => JetPlanes (localFrame D.q D.dq D.J (D.x ξ))
  let f := fun ξ u => Spatial.sq (Spatial.response u (K ξ))
  let g := fun ξ u => 4*π*D.r ξ^2*(f ξ u/u^3)
  have bound {u v a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
      (h : ∀ ξ, a*g ξ u ≤ b*g ξ v) :
      ENNReal.ofReal a * D.signalNorm u ≤ ENNReal.ofReal b * D.signalNorm v := by
    unfold signalNorm angularRecord sphereIntegral
    rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
      ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono
    intro ξ
    dsimp only
    rw [← ENNReal.ofReal_mul ha,← ENNReal.ofReal_mul hb]
    exact ENNReal.ofReal_le_ofReal (h ξ)
  constructor
  · apply bound (by positivity) (by positivity)
    intro ξ
    have h : f ξ s ≤ f ξ t := (local_scales hs hst (K ξ)).1
    unfold g;field_simp
    exact mul_le_mul_of_nonneg_left h (by positivity)
  · apply bound hs.le ht.le
    intro ξ
    have h : s^4*f ξ t ≤ t^4*f ξ s := (local_scales hs hst (K ξ)).2
    unfold g;field_simp
    linarith only [mul_le_mul_of_nonneg_left h (sq_nonneg (D.r ξ))]

theorem finite_scale (hf : D.energy ≠ ∞) {s : ℝ} (hs : 0 < s) : D.signalNorm s ≠ ∞ := by
  obtain ⟨B,hB,hb⟩ := D.signal_tests.1.mp hf
  obtain ⟨t,ht,h⟩ := ((eventually_gt_atTop s).and hb).exists
  have hp := hs.trans ht
  have h1 : D.signalNorm t ≠ ∞ := by
    intro htop
    rw [htop,ENNReal.mul_top (ENNReal.ofReal_ne_zero_iff.mpr hp)] at h
    exact hB (top_unique h)
  intro htop
  have hh := (D.across_scales hs ht.le).1
  rw [htop,ENNReal.mul_top (ENNReal.ofReal_ne_zero_iff.mpr (pow_pos hs 3))] at hh
  exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top h1 (top_unique hh)

theorem visible_at_every_scale {s : ℝ} (hs : 0 < s) :
    0 < D.energy ↔ D.signalNorm s ≠ 0 := by
  refine ⟨fun hp hz => ?_,fun h => D.signal_tests.2.mpr ⟨s,hs,h⟩⟩
  obtain ⟨u,hu,hn⟩ := D.signal_tests.2.mp hp
  rcases le_total s u with h|h
  · have he := (D.across_scales hs h).2
    rw [hz,mul_zero] at he
    exact (ENNReal.mul_pos (ENNReal.ofReal_ne_zero_iff.mpr hs) hn).not_ge he
  · have he := (D.across_scales hu h).1
    rw [hz,mul_zero] at he
    exact (ENNReal.mul_pos (ENNReal.ofReal_ne_zero_iff.mpr (pow_pos hu 3)) hn).not_ge he

end Data

end Radial

end SymmetryOrder

end
