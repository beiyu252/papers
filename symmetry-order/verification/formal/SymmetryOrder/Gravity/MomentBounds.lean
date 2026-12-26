import SymmetryOrder.Gravity.Shells

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Common analytic bounds for the smooth shell counterexamples -/

namespace Shell

def term (f : ℝ → ℝ) (x : ℝ) := |f x| * √|f x|
def FiniteMoment (f : ℝ → ℝ) : Prop :=
  ContinuousOn f (Ioi 0) ∧ IntegrableOn (term f) (Ioi 0)

lemma term_nn (f : ℝ → ℝ) (x : ℝ) : 0 ≤ term f x := by unfold term;positivity

lemma term_c {f : ℝ → ℝ} (h : ContinuousOn f (Ioi 0)) :
    ContinuousOn (term f) (Ioi 0) := h.abs.mul h.abs.sqrt

namespace FiniteMoment
variable {f g : ℝ → ℝ}

theorem const_mul (h : FiniteMoment f) (c : ℝ) :
    FiniteMoment (fun x => c*f x) := by
  refine ⟨continuousOn_const.mul h.1,?_⟩
  have he : term (fun x => c*f x) = fun x => (|c| * √|c|)*term f x := by
    funext x
    rw [term,term,abs_mul,Real.sqrt_mul (abs_nonneg _)]
    ring
  rw [he]
  exact h.2.const_mul _

theorem sub (hf : FiniteMoment f) (hg : FiniteMoment g) :
    FiniteMoment (fun x => f x-g x) := by
  have hc := hf.1.sub hg.1
  refine ⟨hc,((hf.2.add hg.2).const_mul (2*√2 : ℝ)).mono'
    ((term_c hc).aestronglyMeasurable measurableSet_Ioi) ?_⟩
  apply Eventually.of_forall
  intro x
  rw [Real.norm_of_nonneg (term_nn _ _)]
  have aux {a b : ℝ} (ha : 0 ≤ a) (h : a ≤ 2*|b|) :
      a*√a ≤ 2*√2*(|b| * √|b|) := by
    have h1 := mul_le_mul h (Real.sqrt_le_sqrt h) (Real.sqrt_nonneg _) (by positivity)
    rw [Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 2)] at h1
    linarith
  have he := abs_sub (f x) (g x)
  rcases le_total |f x| |g x| with h|h
  · exact (aux (abs_nonneg _) (show |f x-g x| ≤ 2*|g x| by linarith)).trans
      (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (term_nn _ _)) (by positivity))
  · exact (aux (abs_nonneg _) (show |f x-g x| ≤ 2*|f x| by linarith)).trans
      (mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (term_nn _ _)) (by positivity))

theorem bounded (hc : ContinuousOn f (Ioi 0)) (hi : IntegrableOn f (Ioi 0))
    {K : ℝ} (hb : ∀ x > 0, |f x| ≤ K) : FiniteMoment f := by
  refine ⟨hc,(hi.abs.const_mul (√K)).mono'
    ((term_c hc).aestronglyMeasurable measurableSet_Ioi) ?_⟩
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  rw [Real.norm_of_nonneg (term_nn _ _),term,mul_comm]
  exact mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt (hb x hx)) (abs_nonneg _)

lemma small_power {x : ℝ} (h : 0 < x) :
    √(radius x)/x = x^((-5:ℝ)/6) := by
  rw [radius,Real.sqrt_eq_rpow,← Real.rpow_mul h.le,← Real.rpow_sub_one h.ne']
  norm_num

/-- The majorant K√r/r³ has integrable 3/2 moment in x=r³. -/
theorem decay (hc : ContinuousOn f (Ioi 0))
    (h0 : ∀ x ∈ Ioc (0:ℝ) 1, f x = 0) {K : ℝ} (hK : 0 ≤ K)
    (hb : ∀ x > 1, |f x| ≤ K*(√(radius x)/x)) : FiniteMoment f := by
  refine ⟨hc,?_⟩
  rw [← Ioc_union_Ioi_eq_Ioi (zero_le_one : (0:ℝ) ≤ 1),integrableOn_union]
  constructor
  · apply (integrableOn_zero (ε' := ℝ)).congr_fun _ measurableSet_Ioc
    exact fun x hx => by simp [term,h0 x hx]
  · have hi := integrableOn_Ioi_rpow_of_lt (by norm_num : (-5:ℝ)/4 < -1) zero_lt_one
    apply (hi.const_mul (K*√K)).mono'
      (((term_c hc).mono (Ioi_subset_Ioi zero_le_one)).aestronglyMeasurable measurableSet_Ioi)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have hp : 0 < x := zero_lt_one.trans hx
    have he := hb x hx
    rw [small_power hp] at he
    rw [Real.norm_of_nonneg (term_nn _ _)]
    refine (mul_le_mul he (Real.sqrt_le_sqrt he) (Real.sqrt_nonneg _) (by positivity)).trans ?_
    rw [Real.sqrt_mul hK,Real.sqrt_eq_rpow (x^((-5:ℝ)/6)),← Real.rpow_mul hp.le,
      show (-5:ℝ)/4 = -5/6 + -5/6*(1/2) by norm_num,Real.rpow_add hp]
    exact le_of_eq (by ring)

theorem log_finite (hf : FiniteMoment f) {w : ℝ → ℝ} (hw : ContinuousOn w (Ioi 0))
    (hn : ∀ x > 0, 0 ≤ w x) (hb : ∀ x > 0, w x ≤ 2) :
    logIntegral (spectrum w (fun x => |f x|)) ≠ ∞ := by
  have ht : IntegrableOn (fun x => w x * term f x) (Ioi 0) := by
    apply (hf.2.const_mul (2:ℝ)).mono'
      ((hw.mul (term_c hf.1)).aestronglyMeasurable measurableSet_Ioi)
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    rw [Real.norm_of_nonneg (mul_nonneg (hn x hx) (term_nn _ _))]
    exact mul_le_mul_of_nonneg_right (hb x hx) (term_nn _ _)
  rw [log_formula hw hf.1.abs hn (fun _ _ => abs_nonneg _)]
  exact ENNReal.mul_ne_top ENNReal.ofReal_ne_top (by
    change integralPlus (fun x => w x * term f x) ≠ ∞
    rw [integralPlus_eq ht (fun x hx => mul_nonneg (hn x hx) (term_nn _ _))]
    exact ENNReal.ofReal_ne_top)

end FiniteMoment

namespace Tower

variable (T : Tower)

lemma small_radius {x : ℝ} (hx : x ∈ Ioc (0:ℝ) 1) : radius x ≤ 1 :=
  (show Odd 3 by decide).strictMono_pow.le_iff_le.mp (by rw [radius_cube hx.1.le];simpa using hx.2)

lemma large_radius {x : ℝ} (hx : 1 < x) : 1 < radius x :=
  (show Odd 3 by decide).strictMono_pow.lt_iff_lt.mp (by
    rw [radius_cube (zero_le_one.trans hx.le)]; simpa using hx)

theorem mean_moment : FiniteMoment (fun x => T.cluster.m x/x) := by
  apply FiniteMoment.decay
    ((T.cluster.cm.mono Ioi_subset_Ici_self).div continuousOn_id (fun _ h => ne_of_gt h))
    _ (zero_le_one : (0:ℝ) ≤ 1)
  · intro x hx
    have h := zero_lt_one.trans hx
    have hr := large_radius hx
    have hs := Real.sqrt_le_sqrt hr.le
    rw [Real.sqrt_one] at hs
    simp only [Pi.div_apply,id_eq]
    rw [abs_of_nonneg (div_nonneg (T.cluster.mass_nn h.le) h.le),one_mul]
    apply div_le_div_of_nonneg_right _ h.le
    change T.f (radius x)/16 ≤ _
    linarith [T.growth (radius x)]
  · intro x hx
    change T.m x/x = 0
    rw [m,T.zero (by linarith [small_radius hx]),zero_div,zero_div]

theorem finite_logs (hp : FiniteMoment T.cluster.p) :
    logIntegral T.cluster.DS ≠ ∞ ∧ logIntegral T.cluster.DO ≠ ∞ := by
  have ha : FiniteMoment T.cluster.A := hp.const_mul _
  have hb : FiniteMoment T.cluster.B := (T.mean_moment.sub hp).const_mul _
  exact ⟨ha.log_finite T.cluster.w_cont (fun _ h => T.cluster.w_nn h)
    (fun _ h => T.cluster.w_hi h),hb.log_finite T.cluster.w_cont
    (fun _ h => T.cluster.w_nn h) (fun _ h => T.cluster.w_hi h)⟩

end Tower
end Shell

end SymmetryOrder.Radial

end
