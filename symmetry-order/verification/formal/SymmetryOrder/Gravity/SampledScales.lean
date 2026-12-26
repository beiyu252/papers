import SymmetryOrder.Gravity.MetricExamples

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal

namespace SymmetryOrder.Radial.EinsteinInput

/-!
# Recovering energy from sparse comparisons of the measured sum

A measurement at scale s is multiplied by s before comparison. Two
one-sided inequalities still make sense for infinite measurements.
Neither a comparison nor a bound on the sampled values refers to a
matter integral or a station. No regular spacing of the scales is used.
-/

variable {G : ℝ} (A B : EinsteinInput G) {s : ℕ → ℝ} {e : ℕ → ℝ≥0∞}

def scaled (r : ℝ) : ℝ≥0∞ := ENNReal.ofReal r * A.sum r

def sampleBound (s : ℕ → ℝ) : Prop :=
  ∃ b : ℝ≥0∞, b ≠ ∞ ∧ ∀ᶠ n in atTop, A.scaled (s n) ≤ b

def within (s : ℕ → ℝ) (e : ℕ → ℝ≥0∞) : Prop :=
  ∀ᶠ n in atTop, A.scaled (s n) ≤ B.scaled (s n) + e n ∧
    B.scaled (s n) ≤ A.scaled (s n) + e n

theorem sample_limit (hs : Tendsto s atTop atTop) :
    Tendsto (fun n => ENNReal.ofReal (calibration G) * A.scaled (s n)) atTop (𝓝 A.energy) := by
  rw [A.energy_eq]
  simp only [scaled,A.sum_eq]
  exact A.data.theorem4.2.2.2.1.comp hs

theorem sampled_finite (hs : Tendsto s atTop atTop) :
    A.energy ≠ ∞ ↔ A.sampleBound s := by
  constructor
  · intro hf
    rw [A.energy_eq,A.data.tests.2.2.1] at hf
    obtain ⟨b,hb,h⟩ := hf
    refine ⟨b,hb,?_⟩
    filter_upwards [hs.eventually h] with n hn
    rwa [scaled,A.sum_eq]
  · rintro ⟨b,hb,h⟩
    have hle : A.energy ≤ ENNReal.ofReal (calibration G) * b := by
      apply le_of_tendsto (A.sample_limit hs)
      filter_upwards [h] with n hn using mul_le_mul_left' hn _
    exact (lt_of_le_of_lt hle (ENNReal.mul_lt_top ENNReal.ofReal_lt_top hb.lt_top)).ne

private theorem compare_one (hs : Tendsto s atTop atTop) {d : ℝ≥0∞}
    (he : Tendsto e atTop (𝓝 d))
    (h : ∀ᶠ n in atTop, A.scaled (s n) ≤ B.scaled (s n) + e n) :
    A.energy ≤ B.energy + ENNReal.ofReal (calibration G) * d := by
  have hl := ENNReal.Tendsto.const_mul he (Or.inr (ENNReal.ofReal_ne_top (r := calibration G)))
  refine le_of_tendsto_of_tendsto (A.sample_limit hs) ((B.sample_limit hs).add hl) ?_
  filter_upwards [h] with n hn
  simpa only [mul_add] using mul_le_mul_left' hn (ENNReal.ofReal (calibration G))

theorem compare_samples (hs : Tendsto s atTop atTop) {d : ℝ≥0∞}
    (he : Tendsto e atTop (𝓝 d)) (h : A.within B s e) :
    A.energy ≤ B.energy + ENNReal.ofReal (calibration G) * d ∧
    B.energy ≤ A.energy + ENNReal.ofReal (calibration G) * d :=
  ⟨A.compare_one B hs he (h.mono fun _ hh => hh.1),
    B.compare_one A hs he (h.mono fun _ hh => hh.2)⟩

theorem sample_agreement (hs : Tendsto s atTop atTop)
    (he : Tendsto e atTop (𝓝 0)) (h : A.within B s e) :
    A.energy = B.energy := by
  have hh := A.compare_samples B hs he h
  simp only [mul_zero,add_zero] at hh
  exact le_antisymm hh.1 hh.2

theorem station_value (M : ℝ) :
    A.reports M ↔ 0 ≤ M ∧ A.energy = ENNReal.ofReal M := by
  rw [A.reports_iff,Data.reports_iff,A.energy_eq]

theorem sampled_stability (hs : Tendsto s atTop atTop)
    {δ : ℝ} (hd : 0 ≤ δ) (he : Tendsto e atTop (𝓝 (ENNReal.ofReal δ)))
    (h : A.within B s e) (hb : B.sampleBound s) :
    A.reports A.energy.toReal ∧ B.reports B.energy.toReal ∧
      |A.energy.toReal - B.energy.toReal| ≤ calibration G * δ := by
  obtain ⟨h₁,h₂⟩ := A.compare_samples B hs he h
  have b := (B.sampled_finite hs).mpr hb
  have t : ENNReal.ofReal (calibration G) * ENNReal.ofReal δ ≠ ∞ :=
    ENNReal.mul_ne_top ENNReal.ofReal_ne_top ENNReal.ofReal_ne_top
  have a := (lt_of_le_of_lt h₁ (ENNReal.add_lt_top.mpr ⟨b.lt_top,t.lt_top⟩)).ne
  refine ⟨(A.station_value _).mpr ⟨ENNReal.toReal_nonneg,(ENNReal.ofReal_toReal a).symm⟩,
    (B.station_value _).mpr ⟨ENNReal.toReal_nonneg,(ENNReal.ofReal_toReal b).symm⟩,?_⟩
  have h₃ := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨b,t⟩) h₁
  have h₄ := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨a,t⟩) h₂
  rw [ENNReal.toReal_add b t,ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (calibration_pos A.grav).le,ENNReal.toReal_ofReal hd] at h₃
  rw [ENNReal.toReal_add a t,ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (calibration_pos A.grav).le,ENNReal.toReal_ofReal hd] at h₄
  exact abs_sub_le_iff.mpr ⟨by linarith,by linarith⟩

theorem sampled_energy {T : Type*} (S : T → EinsteinInput G) (t₀ : T)
    (hs : Tendsto s atTop atTop) (e : T → ℕ → ℝ≥0∞)
    (he : ∀ t, Tendsto (e t) atTop (𝓝 0))
    (h : ∀ t, (S t).within (S t₀) s (e t)) :
    (∀ t, (S t).energy = (S t₀).energy ∧
      (S t₀).energy + (S t).binding = (S t).inertia) ∧
    ((∃! M : ℝ, ∀ t, (S t).reports M) ↔ (S t₀).sampleBound s) ∧
    (∀ r > 0, (∃! M : ℝ, 0 < M ∧ ∀ t, (S t).reports M) ↔
      (S t₀).sampleBound s ∧ (S t₀).sum r ≠ 0) ∧
    ∀ (t : T) (M : ℝ), (S t).reports M →
      (S t).inertia ≠ ∞ ∧ (S t).binding ≠ ∞ ∧
        M = (S t).inertia.toReal - (S t).binding.toReal := by
  have same (t : T) := (S t).sample_agreement (S t₀) hs (he t) (h t)
  have value (M : ℝ) : (∀ t, (S t).reports M) ↔
      0 ≤ M ∧ (S t₀).energy = ENNReal.ofReal M := by
    refine ⟨fun hM => ((S t₀).station_value _).mp (hM t₀),?_⟩
    rintro ⟨hn,hM⟩ t
    exact ((S t).station_value _).mpr ⟨hn,(same t).trans hM⟩
  have uniq (x y : ℝ) (hx : ∀ t, (S t).reports x) (hy : ∀ t, (S t).reports y) :
      x = y := by
    obtain ⟨hx,hx'⟩ := (value _).mp hx
    obtain ⟨hy,hy'⟩ := (value _).mp hy
    exact (ENNReal.ofReal_eq_ofReal_iff hx hy).mp (hx'.symm.trans hy')
  have fin (x : ℝ) (hx : ∀ t, (S t).reports x) : (S t₀).energy ≠ ∞ :=
    ((value _).mp hx).2 ▸ ENNReal.ofReal_ne_top
  have existsReal (hf : (S t₀).energy ≠ ∞) : ∀ t, (S t).reports (S t₀).energy.toReal :=
    (value _).mpr ⟨ENNReal.toReal_nonneg,(ENNReal.ofReal_toReal hf).symm⟩
  refine ⟨fun t => ⟨same t,?_⟩,?_,?_,?_⟩
  · rw [← same t,energy_eq,binding_eq,inertia_eq]
    exact (S t).data.balance
  · rw [← (S t₀).sampled_finite hs]
    constructor
    · rintro ⟨x,hx,_⟩
      exact fin x hx
    · intro hf
      exact ⟨_,existsReal hf,fun y hy => uniq y _ hy (existsReal hf)⟩
  · intro r hr
    have vis : 0 < (S t₀).energy ↔ (S t₀).sum r ≠ 0 := by
      rw [energy_eq,sum_eq,(S t₀).data.total_visible hr]
    rw [← (S t₀).sampled_finite hs,← vis]
    constructor
    · rintro ⟨x,⟨hp,hx⟩,_⟩
      exact ⟨fin x hx,by rw [((value x).mp hx).2];exact ENNReal.ofReal_pos.mpr hp⟩
    · rintro ⟨hf,hp⟩
      exact ⟨_,⟨ENNReal.toReal_pos hp.ne' hf,existsReal hf⟩,
        fun y hy => uniq y _ hy.2 (existsReal hf)⟩
  · intro t M hM
    obtain ⟨_,_,_,hi,hb,hm,_⟩ :=
      (S t).data.measured_balance (((S t).reports_iff _).mp hM)
    rw [inertia_eq,binding_eq]
    exact ⟨hi,hb,hm⟩

/-- The discrepancy used for sharpness is computable from the two curves
alone. Real conversion is used only after proving both readings finite. -/
def gap (s : ℕ → ℝ) (n : ℕ) : ℝ≥0∞ :=
  ENNReal.ofReal |s n * (A.sum (s n)).toReal - s n * (B.sum (s n)).toReal|

theorem exact_gap {x y : ℝ} (hx : A.reports x) (hy : B.reports y)
    (hs : Tendsto s atTop atTop) :
    A.within B s (A.gap B s) ∧
    Tendsto (A.gap B s) atTop (𝓝 (ENNReal.ofReal (|x-y| / calibration G))) := by
  have ca := calibration_pos A.grav
  obtain ⟨_,_,hf,_,_,_,hl⟩ := A.data.measured_balance ((A.reports_iff _).mp hx)
  obtain ⟨_,_,hk,_,_,_,hm⟩ := B.data.measured_balance ((B.reports_iff _).mp hy)
  rw [← A.sum_eq] at hf hl
  rw [← B.sum_eq] at hk hm
  constructor
  · filter_upwards [hs.eventually (eventually_gt_atTop (0:ℝ))] with n hn
    have tmp (X : EinsteinInput G) (hX : X.sum (s n) ≠ ∞) :
        X.scaled (s n) = ENNReal.ofReal (s n * (X.sum (s n)).toReal) := by
      rw [scaled,ENNReal.ofReal_mul hn.le,ENNReal.ofReal_toReal hX]
    rw [tmp A (hf _ hn),tmp B (hk _ hn),gap,
      ← ENNReal.ofReal_add (mul_nonneg hn.le ENNReal.toReal_nonneg) (abs_nonneg _),
      ← ENNReal.ofReal_add (mul_nonneg hn.le ENNReal.toReal_nonneg) (abs_nonneg _)]
    have u := le_abs_self (s n * (A.sum (s n)).toReal - s n * (B.sum (s n)).toReal)
    have v := neg_le_abs (s n * (A.sum (s n)).toReal - s n * (B.sum (s n)).toReal)
    exact ⟨ENNReal.ofReal_le_ofReal (by linarith),ENNReal.ofReal_le_ofReal (by linarith)⟩
  · change Tendsto (fun r => calibration G * (r * (A.sum r).toReal)) atTop (𝓝 x) at hl
    change Tendsto (fun r => calibration G * (r * (B.sum r).toReal)) atTop (𝓝 y) at hm
    have hh := ENNReal.tendsto_ofReal (((hl.sub hm).abs.div_const (calibration G)).comp hs)
    apply hh.congr'
    filter_upwards with n
    simp only [Function.comp_apply,gap]
    rw [← mul_sub,abs_mul,abs_of_pos ca,mul_div_cancel_left₀ _ ca.ne']

/-- Two actual smooth finite metrics attain the error coefficient at
a strictly positive discrepancy, for every sequence tending to infinity. -/
theorem sampled_sharp (hg : 0 < G) (hs : Tendsto s atTop atTop) :
    ∃ A B : EinsteinInput G, ∃ δ : ℝ, 0 < δ ∧
      A.reports 1 ∧ B.reports 2 ∧ B.sampleBound s ∧
      A.within B s (A.gap B s) ∧
      Tendsto (A.gap B s) atTop (𝓝 (ENNReal.ofReal δ)) ∧
      |A.energy.toReal - B.energy.toReal| = calibration G * δ := by
  have ha : 0 < 16*G := by positivity
  have hb : 0 < 32*G := by positivity
  let X := (Plummer.centralProfile ha hg).clock.sample 0
  let Y := (Plummer.centralProfile hb hg).clock.sample 0
  have hx : X.reports 1 := by
    rw [← div_self ha.ne']
    exact ((Plummer.finite_metric ha hg).2.2.2.1 0).1
  have hy : Y.reports 2 := by
    rw [show (2 : ℝ) = 32*G/(16*G) by field_simp;ring]
    exact ((Plummer.finite_metric hb hg).2.2.2.1 0).1
  have hX := ((X.station_value _).mp hx).2
  have hY := ((Y.station_value _).mp hy).2
  have bound : Y.sampleBound s := (Y.sampled_finite hs).mp (by
    rw [hY]
    exact ENNReal.ofReal_ne_top)
  obtain ⟨h,he⟩ := X.exact_gap Y hx hy hs
  have hc := calibration_pos hg
  refine ⟨X,Y,_,?_,hx,hy,bound,h,he,?_⟩
  · norm_num
    positivity
  · rw [hX,hY,ENNReal.toReal_ofReal (by norm_num),ENNReal.toReal_ofReal (by norm_num)]
    field_simp

end SymmetryOrder.Radial.EinsteinInput

end
