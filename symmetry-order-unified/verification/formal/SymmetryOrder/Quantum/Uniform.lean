import SymmetryOrder.Quantum.PairBounds

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Probe

/-! # Two lower bounds on the error of the maximally mixed probe -/

def halfLevel (d : ℝ) := 1/2 + 1/d
def slack (c d : ℝ) := mu c * (1 - halfLevel d ^ 2)
def aCoeff (c d : ℝ) := lower c + slack c d / 4
def bCoeff (c d : ℝ) := mu c / (d-1)

lemma a_formula (c d : ℝ) (hc : 0 ≤ c) :
    aCoeff c d = lower c + c*(1-(1/2+1/d)^2)/(8*(1+c)^2) := by
  unfold aCoeff slack mu halfLevel
  field_simp
  ring

lemma b_formula (c d : ℝ) (hc : 0 ≤ c) (hd : 1 < d) :
    bCoeff c d = c/(2*(d-1)*(1+c)^2) := by
  unfold bCoeff mu
  have := sub_pos.mpr hd
  field_simp

lemma compare_increments {a b : ℝ} (h : a < b) {F D P Q : ℝ → ℝ}
    (hF : ∀ x, HasDerivAt F (D x) x) (hP : ∀ x, HasDerivAt P (Q x) x)
    (hD : ∀ x ∈ Icc a b, Q x ≤ D x) : P b-P a ≤ F b-F a := by
  have d (t) := (hF t).sub (hP t)
  obtain ⟨x,hx,e⟩ := exists_hasDerivAt_eq_slope (fun x => F x-P x) (fun x => D x-Q x) h
    (fun t _ => (d t).continuousAt.continuousWithinAt) (fun t _ => d t)
  have h1 := sub_nonneg.mpr (hD x ⟨hx.1.le,hx.2.le⟩)
  rw [e,le_div_iff₀ (sub_pos.mpr h)] at h1
  linarith

variable {ι : Type*} [Fintype ι] [Nonempty ι] {x : ι → ℝ}

lemma path_base {c t k : ℝ} (hx : Prob x) (hc : 0 ≤ c) (hu : 0 ≤ t)
    (h : ∀ i j, i ≠ j → k ≤ slope c (mix x (uniform ι) t i) (mix x (uniform ι) t j)) :
    2*k*t*sqNorm (deviation x) ≤ pathD c x t := by
  have hh : (∑ i, ∑ j, (deviation x i-deviation x j)^2)*k ≤
      ∑ i, ∑ j, (deviation x i-deviation x j)^2*
        slope c (mix x (uniform ι) t i) (mix x (uniform ι) t j) := by
    simp only [Finset.sum_mul]
    apply Finset.sum_le_sum
    intro i _
    apply Finset.sum_le_sum
    intro j _
    by_cases he : i = j
    · simp [he]
    exact mul_le_mul_of_nonneg_left (h i j he) (sq_nonneg _)
  rw [pair_sq (centered hx)] at hh
  apply le_of_mul_le_mul_left _ (dim_pos ι)
  rw [pair_d hx hc]
  exact le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left hh hu)

lemma half_bound {i j : ι} (h : i ≠ j) (hx : Prob x)
    {t : ℝ} (ht : t ∈ Icc (0:ℝ) (1/2)) :
    mix x (uniform ι) t i + mix x (uniform ι) t j ≤ halfLevel (dim ι) := by
  have h1 := (uniform_prob ι).pair h
  unfold uniform at h1
  unfold mix halfLevel uniform
  rw [one_div (dim ι)]
  nlinarith [mul_le_mul_of_nonneg_left (hx.pair h) ht.1,
    mul_nonneg (sub_nonneg.mpr ht.2) (sub_nonneg.mpr h1)]

theorem quadratic {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hx : Prob x) :
    aCoeff c (dim ι)*sqNorm (deviation x) ≤ score c x - score c (uniform ι) := by
  let V := sqNorm (deviation x)
  let P := fun k t : ℝ => k*t^2*V
  have d (k t : ℝ) : HasDerivAt (P k) (2*k*t*V) t := by
    apply ((((hasDerivAt_id' t).pow 2).const_mul k).mul_const V).congr_deriv
    simp only [Nat.cast_ofNat,Nat.reduceSub,mul_one]
    ring
  have he := compare_increments (by norm_num : (0:ℝ) < 1/2) (score_d hc x)
    (d (lower c+slack c (dim ι))) (by
      intro t hm
      apply path_base hx hc hm.1
      intro i j hij
      have hp := hx.mix (uniform_prob ι)
        (show t ∈ Icc (0:ℝ) 1 from ⟨hm.1,by linarith [hm.2]⟩)
      have hb := slack_bound hc ht (hp.1 i) (hp.1 j) (hp.pair hij)
      refine le_trans ?_ hb
      apply add_le_add_left
      have h := pow_le_pow_left₀ (add_nonneg (hp.1 i) (hp.1 j))
        (half_bound hij hx hm) 2
      unfold slack mu
      rw [div_mul_eq_mul_div]
      exact div_le_div_of_nonneg_right
        (mul_le_mul_of_nonneg_left (sub_le_sub_left h _) hc) (by positivity))
  have hl := compare_increments (by norm_num : (1:ℝ)/2 < 1) (score_d hc x)
    (d (lower c)) (by
      intro t hm
      have hu : t ∈ Icc (0:ℝ) 1 := ⟨by linarith [hm.1],hm.2⟩
      have hp := hx.mix (uniform_prob ι) hu
      exact path_base hx hc hu.1 (fun i j hij =>
        le_trans (le_add_of_nonneg_right (by apply div_nonneg <;> positivity))
          (slope_bound hc ht (hp.1 i) (hp.1 j) (hp.pair hij))))
  have h0 : mix x (uniform ι) 0 = uniform ι := funext fun _ => by simp [mix]
  have h1 : mix x (uniform ι) 1 = x := funext fun _ => by simp [mix]
  unfold P V at he hl
  rw [h0] at he
  rw [h1] at hl
  unfold aCoeff
  linarith

lemma path_fourth {c t : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hx : Prob x)
    (hd : 1 < dim ι) (hu : t ∈ Icc (0:ℝ) 1) :
    4*bCoeff c (dim ι)*t^3*sqNorm (deviation x)^2 ≤ pathD c x t := by
  have hp := hx.mix (uniform_prob ι) hu
  have h0 := hu.1
  have he : mu c*t^2*fourth (deviation x) ≤
      ∑ i, ∑ j, (deviation x i-deviation x j)^2 *
        slope c (mix x (uniform ι) t i) (mix x (uniform ι) t j) := by
    unfold fourth
    simp only [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    apply Finset.sum_le_sum
    intro j _
    by_cases h : i = j
    · simp [h]
    have hh := (le_add_of_nonneg_left (lower_nonneg hc ht)).trans
      (slope_bound hc ht (hp.1 i) (hp.1 j) (hp.pair h))
    have e : mix x (uniform ι) t i - mix x (uniform ι) t j =
        t*(deviation x i - deviation x j) := by unfold mix deviation uniform; ring
    rw [e] at hh
    exact le_trans (le_of_eq (by unfold mu;ring))
      (mul_le_mul_of_nonneg_left hh (sq_nonneg _))
  apply le_of_mul_le_mul_left _ (dim_pos ι)
  rw [pair_d hx hc]
  have h1 := mul_le_mul_of_nonneg_left (fourth_bound (centered hx) hd)
    (mul_nonneg (mu_nonneg hc) (sq_nonneg t))
  exact le_trans (le_of_eq (by unfold bCoeff; ring))
    (mul_le_mul_of_nonneg_left (h1.trans he) h0)

theorem quartic {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) (hx : Prob x)
    (hd : 1 < dim ι) :
    bCoeff c (dim ι)*sqNorm (deviation x)^2 ≤ score c x-score c (uniform ι) := by
  have d (s : ℝ) : HasDerivAt (fun t : ℝ => bCoeff c (dim ι)*t^4*sqNorm (deviation x)^2)
      (4*bCoeff c (dim ι)*s^3*sqNorm (deviation x)^2) s := by
    apply ((((hasDerivAt_id' s).pow 4).const_mul _).mul_const _).congr_deriv
    simp only [Nat.cast_ofNat,Nat.reduceSub,mul_one]
    ring
  have he := compare_increments zero_lt_one (score_d hc x) d
    (fun _ hu => path_fourth hc ht hx hd hu)
  have h0 : mix x (uniform ι) 0 = uniform ι := funext fun _ => by simp [mix]
  have h1 : mix x (uniform ι) 1 = x := funext fun _ => by simp [mix]
  simpa [h0,h1] using he

end Probe

end SymmetryOrder

end
