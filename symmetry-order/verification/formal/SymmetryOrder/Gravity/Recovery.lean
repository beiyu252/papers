import SymmetryOrder.Gravity.Unbounded

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# From the conserved sum to gravitational energy

All limit, detector and positivity facts used here are derived from
Cluster. In particular neither the observer nor the conservation theorem
is given the limit of either channel as a hypothesis.
-/

def calibration (G : ℝ) := 3 / (2 * √2 * π ^ 2 * G)
def estimate (G : ℝ) (D : ℝ → ℝ≥0∞) (s : ℝ) :=
  ENNReal.ofReal (calibration G) * (ENNReal.ofReal s * D s)

lemma calibration_pos {G : ℝ} (hG : 0 < G) : 0 < calibration G := by
  unfold calibration
  positivity

theorem calibration_identity {G : ℝ} (hG : 0 < G) :
    calibration G * (4*π*√2*G/3) * (π/2) = 1 := by
  unfold calibration
  field_simp
  ring

namespace Cluster
variable {G : ℝ} (C : Cluster G)

private theorem calibrated_limit (D H : ℝ → ℝ≥0∞)
    (hs : ∀ s : ℝ, 0 < s → ENNReal.ofReal s * D s =
      ENNReal.ofReal (4*π*√2*G/3) * H (scale G s))
    (hh : Tendsto H atTop (𝓝 (ENNReal.ofReal (π/2) * C.energy))) :
    Tendsto (estimate G D) atTop (𝓝 C.energy) := by
  have hg := C.grav
  have h0 := ENNReal.Tendsto.const_mul (hh.comp (scale_infty hg))
    (Or.inr (ENNReal.ofReal_ne_top (r := 4*π*√2*G/3)))
  have h1 := ENNReal.Tendsto.const_mul h0
    (Or.inr (ENNReal.ofReal_ne_top (r := calibration G)))
  rw [← mul_assoc, ← mul_assoc, ← ENNReal.ofReal_mul (calibration_pos hg).le,
    ← ENNReal.ofReal_mul (mul_nonneg (calibration_pos hg).le (by positivity)),
    calibration_identity hg, ENNReal.ofReal_one,one_mul] at h1
  refine h1.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s h
  rw [estimate, hs s h]
  rfl

theorem normalized_limits :
    Tendsto (fun k => integralPlus (C.ord k)) atTop (𝓝 (ENNReal.ofReal (π/2)*C.energy)) ∧
    Tendsto (fun k => integralPlus (C.sym k) + integralPlus (C.ord k))
      atTop (𝓝 (ENNReal.ofReal (π/2)*C.energy)) := by
  rcases C.mass_dichotomy with ⟨M,h⟩|h
  · rw [C.energy_of_limit h, ← ENNReal.ofReal_mul (by positivity : 0 ≤ π/2), mul_comm (π/2)]
    obtain ⟨hs,ho⟩ := C.finite_coefficients h
    exact ⟨ho, by simpa only [zero_add] using hs.add ho⟩
  · rw [C.energy_of_unbounded h,
      ENNReal.mul_top (ENNReal.ofReal_ne_zero_iff.mpr (by positivity))]
    have ho := C.unbounded_coefficient h
    exact ⟨ho, tendsto_nhds_top_mono' ho (fun _ => le_add_self)⟩

theorem recover_order :
    Tendsto (estimate G C.DO) atTop (𝓝 C.energy) :=
  C.calibrated_limit C.DO _ (fun _ h => C.DO_scaled h) C.normalized_limits.1

/-- The main scale formula, also at infinite energy. -/
theorem recover :
    Tendsto (estimate G C.total) atTop (𝓝 C.energy) := by
  apply C.calibrated_limit _ _ _ C.normalized_limits.2
  intro s hs
  rw [total,mul_add,C.DS_scaled hs,C.DO_scaled hs,mul_add]

/-- Agreement only for all sufficiently large scales already suffices. -/
theorem energy_eq_of_total {D : Cluster G}
    (same : C.total =ᶠ[atTop] D.total) : C.energy = D.energy := by
  apply tendsto_nhds_unique_of_eventuallyEq C.recover D.recover
  filter_upwards [same] with s hs
  rw [estimate,estimate,hs]

/-- No time translation action, no Hamiltonian and no asymptotic normalization.
The hypothesis is equality of TOTAL detector readings at positive scales. -/
theorem energy_conservation {Time : Type*} (evolution : Time → Cluster G)
    (conserved : ∀ t t' s, 0 < s → (evolution t).DS s + (evolution t).DO s =
      (evolution t').DS s + (evolution t').DO s) :
    ∀ t t', (evolution t).energy = (evolution t').energy := by
  intro t t'
  apply energy_eq_of_total
  filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs using conserved t t' s hs

/-- This adds the finite and strictly positive conclusion, explicitly distinguishing
the initial bound and nonempty mass witness from conservation. -/
theorem finite_conservation {Time : Type*} (evolution : Time → Cluster G)
    (t₀ : Time)
    (conserved : ∀ t s, 0 < s → (evolution t).total s = (evolution t₀).total s)
    (bounded : ∃ b, ∀ x ≥ 0, (evolution t₀).m x ≤ b)
    (nonempty : ∃ x ≥ 0, 0 < (evolution t₀).m x) :
    ∃ M : ℝ, 0 < M ∧ ∀ t, (evolution t).energy = ENNReal.ofReal M ∧
      Tendsto (evolution t).m atTop (𝓝 M) := by
  obtain ⟨b,hb⟩ := bounded
  obtain ⟨x,hx,hpos⟩ := nonempty
  have hfin : (evolution t₀).energy ≠ ∞ :=
    ne_of_lt (lt_of_le_of_lt (iSup_le fun y : ℝ =>
      ENNReal.ofReal_le_ofReal (hb (max y 0) (le_max_right y 0))) ENNReal.ofReal_lt_top)
  rcases (evolution t₀).mass_dichotomy with ⟨M,hm⟩|hh
  · have hp := hpos.trans_le ((evolution t₀).upper hm hx)
    refine ⟨M,hp,fun t => ?_⟩
    have he : (evolution t).energy = (evolution t₀).energy := by
      apply energy_eq_of_total
      filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs using conserved t s hs
    have he' := he.trans ((evolution t₀).energy_of_limit hm)
    refine ⟨he',?_⟩
    rcases (evolution t).mass_dichotomy with ⟨m',hm'⟩|hh
    · have e := ENNReal.ofReal_eq_ofReal_iff ((evolution t).limit_nn hm') hp.le
      rw [← e.mp (((evolution t).energy_of_limit hm').symm.trans he')]
      exact hm'
    · exact (hfin (he.symm.trans ((evolution t).energy_of_unbounded hh))).elim
  · exact (hfin ((evolution t₀).energy_of_unbounded hh)).elim

/-- Operational Eq. (23): use only q and the circular speed in the instrument
formula. For m=0 use the continuous zero extension of the speed. -/
def speedSq (x : ℝ) := C.u x/(1-2*C.u x)
def spinSq (x : ℝ) := C.q x ^ 2 * (1-C.speedSq x)
def spinMass (x : ℝ) := radius x / (3*G) * (1 - C.spinSq x)

theorem speed_bounds {x : ℝ} (hx : 0 < x) :
    0 ≤ C.speedSq x ∧ C.speedSq x < 1/4 := by
  have hw := C.u_lt hx
  have hd : 0 < 1-2*C.u x := by linarith
  exact ⟨div_nonneg (C.u_nn hx) hd.le,(div_lt_iff₀ hd).mpr (by linarith)⟩

theorem spin_law {x : ℝ} (hx : 0 < x) : C.spinSq x = 1-3*C.u x := by
  have hd : 0 < 1-2*C.u x := by linarith [C.u_lt hx]
  rw [spinSq, C.q_sq hx, speedSq,mul_sub,mul_one,mul_div_cancel₀ _ hd.ne']
  ring

theorem spin_is_mass {x : ℝ} (hx : 0 < x) : C.spinMass x = C.m x := by
  have hg := C.grav
  have hr := radius_pos hx
  rw [spinMass,C.spin_law hx,u]
  field_simp
  ring

theorem spin_limit : Tendsto (fun x => ENNReal.ofReal (C.spinMass x)) atTop (𝓝 C.energy) := by
  have h : Tendsto (fun x => ENNReal.ofReal (C.m x)) atTop (𝓝 C.energy) := by
    rcases C.mass_dichotomy with ⟨M,hm⟩|hm
    · rw [C.energy_of_limit hm]
      exact ENNReal.tendsto_ofReal hm
    · rw [C.energy_of_unbounded hm]
      exact ENNReal.tendsto_ofReal_atTop.comp hm
  apply h.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx using congrArg ENNReal.ofReal
    (C.spin_is_mass hx).symm

/-- Literal O(1/s) criterion from Eq. (25), phrased for extended readings. -/
def tailBound (D : ℝ → ℝ≥0∞) : Prop :=
  ∃ B : ℝ≥0∞, B ≠ ∞ ∧ ∀ᶠ s in atTop, ENNReal.ofReal s * D s ≤ B

theorem finite_iff_tail {D : ℝ → ℝ≥0∞} (h : Tendsto (estimate G D) atTop (𝓝 C.energy)) :
    C.energy ≠ ∞ ↔ tailBound D := by
  have hc := ENNReal.ofReal_ne_zero_iff.mpr (calibration_pos C.grav)
  constructor
  · intro he
    obtain ⟨n,hn⟩ := ENNReal.exists_nat_gt he
    refine ⟨_,ENNReal.mul_ne_top (ENNReal.inv_ne_top.mpr hc) (ENNReal.natCast_ne_top n),?_⟩
    filter_upwards [h.eventually (gt_mem_nhds hn)] with s hs
    exact (ENNReal.mul_le_iff_le_inv hc ENNReal.ofReal_ne_top).mp hs.le
  · rintro ⟨B,hB,hb⟩
    have hh : C.energy ≤ ENNReal.ofReal (calibration G) * B := by
      apply le_of_tendsto h
      filter_upwards [hb] with s hs using (ENNReal.mul_le_mul_left hc ENNReal.ofReal_ne_top).mpr hs
    exact ne_of_lt (lt_of_le_of_lt hh (lt_top_iff_ne_top.mpr
      (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hB)))

theorem order_criterion : C.energy ≠ ∞ ↔ tailBound C.DO :=
  C.finite_iff_tail C.recover_order

theorem total_criterion : C.energy ≠ ∞ ↔ tailBound C.total :=
  C.finite_iff_tail C.recover

theorem physical_energy_conservation {Time : Type*} (evolution : Time → Cluster G) (t₀ : Time)
    (conserved : ∀ t s, 0 < s → (evolution t).total s = (evolution t₀).total s)
    (initial : tailBound (evolution t₀).total)
    (matter : ∃ x ≥ 0, 0 < (evolution t₀).m x) :
    ∃! M : ℝ, 0 < M ∧ ∀ t, (evolution t).energy = ENNReal.ofReal M ∧
      Tendsto (evolution t).m atTop (𝓝 M) := by
  have hfin := (evolution t₀).total_criterion.mpr initial
  have hb : ∃ b, ∀ x ≥ 0, (evolution t₀).m x ≤ b := by
    rcases (evolution t₀).mass_dichotomy with ⟨M,hm⟩|hu
    · exact ⟨M,fun _ h => (evolution t₀).upper hm h⟩
    · exact (hfin ((evolution t₀).energy_of_unbounded hu)).elim
  obtain ⟨M,hM,h⟩ := finite_conservation evolution t₀ conserved hb matter
  exact ⟨M,⟨hM,h⟩,fun _ h' => tendsto_nhds_unique (h'.2 t₀).2 (h t₀).2⟩

end Cluster

end SymmetryOrder.Radial

end
