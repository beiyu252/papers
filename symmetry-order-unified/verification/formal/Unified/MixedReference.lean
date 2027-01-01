import Unified.SquareGap
import Unified.PriorLaws
import Unified.KosakiRisk

/-! A finite, nonzero witness independent of the dimension. Mixing a
second input into the reference gives the sharp universal cap log 2. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) (S : Submodule ℝ A) {t : ℝ}

def blend (ω η : Input A) : Input A where
  read := (1/2 : ℝ) • (ω.read + η.read)
  unit := by simp [ω.unit,η.unit]; norm_num
  realStar x := by simp [ω.realStar,η.realStar]
  positive x := mul_nonneg (by norm_num : (0:ℝ) ≤ 1/2) (add_nonneg (ω.positive x) (η.positive x))

theorem prior_positive (one : (1:A) ∈ S) (ht : t ∈ Ioo (0:ℝ) 1)
    {y : A} (hy : y ∈ S) (diff : ω.read y ≠ η.read y) :
    0 < profile (quantum ω η) S t := by
  let x := t • (1:A)
  have ok := normalized ω η (S := (S : Set A)) (fun r => S.smul_mem r one)
  have base : risk (quantum ω η) t x = t*(1-t) := by
    rw [risk_expansion]
    simp [x,form,ω.unit,η.unit]
    ring
  apply lt_of_le_of_ne (unit_profile ok ht).1
  intro eq
  have low : bayes (quantum ω η) S t = t*(1-t) := by
    rw [profile,eq_comm,sub_eq_zero,eq_comm,div_eq_iff (normalizer ht).ne',one_mul] at eq
    exact eq
  have zero : (defect ω η t x y)^2 ≤ 0 * form ω η t y y := by
    apply parabola (diagonal_nonnegative ω η ht y)
    intro r
    have sub : x + r • y ∈ (S : Set A) := S.add_mem (S.smul_mem t one) (S.smul_mem r hy)
    have le := bayes_le (quantum ω η) ht sub
    linarith [scalar_increment ω η t r x y]
  have fact : defect ω η t x y = t*(1-t)*(ω.read y-η.read y) := by
    simp [defect,x,form]
    ring
  rw [fact,zero_mul] at zero
  exact (pow_pos (abs_pos.mpr (mul_ne_zero (normalizer ht).ne' (sub_ne_zero.mpr diff))) 2).not_ge
    (by rwa [sq_abs])

theorem variance (z : A) : (ω.read z)^2 ≤ square ω z := by
  have h := ω.positive (z-ω.read z • (1:A))
  simp only [star_sub,star_smul,star_trivial,star_one,sub_mul,mul_sub,mul_smul_comm,
    smul_mul_assoc,mul_one,one_mul,map_sub,map_smul,smul_eq_mul,ω.realStar,ω.unit] at h
  unfold square
  linarith

omit [StarModule ℝ A] in
theorem risk_from_scalars (ht : t ∈ Ioo (0:ℝ) 1) (r : ℝ) :
    t*(1-t)/(1+t) ≤ t*(1-r)^2 + (1-t)*((1/2)*r^2) := by
  have ht0 := ht.1
  rw [div_le_iff₀ (by positivity : 0 < 1+t)]
  nlinarith [sq_nonneg ((1+t)*r-2*t)]

theorem blend_bound (one : (1:A) ∈ S) (ht : t ∈ Ioo (0:ℝ) 1) :
    profile (quantum ω (blend ω η)) S t / t ≤ (1+t)⁻¹ := by
  have ok := normalized ω (blend ω η) (S := (S : Set A)) (fun r => S.smul_mem r one)
  have lo : t*(1-t)/(1+t) ≤ bayes (quantum ω (blend ω η)) S t := by
    refine le_bayes ok fun z _ => (risk_from_scalars ht (ω.read z)).trans ?_
    apply add_le_add
    · apply mul_le_mul_of_nonneg_left _ ht.1.le
      simpa only [map_sub,ω.unit] using variance ω (1-z)
    · apply mul_le_mul_of_nonneg_left _ (sub_nonneg.mpr ht.2.le)
      have u := variance ω (star z)
      rw [ω.realStar] at u
      exact mul_le_mul_of_nonneg_left (u.trans (le_add_of_nonneg_right (η.positive (star z))))
        (by norm_num : (0:ℝ) ≤ 1/2)
  have ht0 := ht.1
  have hp := sub_pos.mpr ht.2
  exact (div_le_div_of_nonneg_right
    (sub_le_sub_left (div_le_div_of_nonneg_right lo (normalizer ht).le) 1) ht.1.le).trans_eq
    (by field_simp; ring)

end Unified.Cosmos
