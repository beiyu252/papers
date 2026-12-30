import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Scalar and finite-spectrum change of scoring rule. No positivity
assumption on the smallest eigenvalue is required. -/
noncomputable section
namespace Unified
open MeasureTheory Finset

def weight (ι : Type) [Fintype ι] : ℝ := (Fintype.card ι : ℝ)⁻¹

def atom (a t x : ℝ) := t*(1-t)*(x-a)^2 / (t*x+(1-t)*a)

/-- Continuous endpoint convention for the density G_t/t. -/
def kernel (a x t : ℝ) :=
  if x = 0 then a else (1-t)*(x-a)^2 / (a+t*(x-a))

theorem mix_pos {a x t : ℝ} (ha : 0 < a) (hx : 0 ≤ x) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    0 < t*x+(1-t)*a :=
  add_pos_of_nonneg_of_pos (mul_nonneg ht.1.le hx) (mul_pos (sub_pos.mpr ht.2) ha)

theorem kernel_eq {a t : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioo (0:ℝ) 1) (x : ℝ) :
    kernel a x t = atom a t x / t := by
  have h := ht.1.ne'
  have u : 0 < 1-t := sub_pos.mpr ht.2
  unfold kernel atom
  split
  · subst x
    simp only [mul_zero, zero_add, zero_sub, neg_sq]
    field_simp
  · rw [show t*x+(1-t)*a = a+t*(x-a) by ring, div_right_comm]
    field_simp

theorem denom_pos {a x t : ℝ} (ha : 0 < a) (hx : 0 < x)
    (ht : t ∈ Set.uIcc (0:ℝ) 1) : 0 < a+t*(x-a) := by
  rw [Set.uIcc_of_le zero_le_one] at ht
  rw [show a+t*(x-a) = t*x+(1-t)*a by ring]
  rcases ht.2.eq_or_lt with e|l
  · rw [e]; simpa using hx
  exact add_pos_of_nonneg_of_pos (mul_nonneg ht.1 hx.le) (mul_pos (sub_pos.mpr l) ha)

theorem kernel_continuous {a x : ℝ} (ha : 0 < a) (hx : 0 ≤ x) :
    ContinuousOn (kernel a x) (Set.uIcc 0 1) := by
  unfold kernel
  by_cases h : x = 0
  · simp only [if_pos h]; exact continuousOn_const
  simp only [if_neg h]
  exact ContinuousOn.div (by fun_prop) (by fun_prop)
    (fun _ ht => (denom_pos ha (lt_of_le_of_ne hx (Ne.symm h)) ht).ne')

theorem integrate_atom {a x : ℝ} (ha : 0 < a) (hx : 0 ≤ x) :
    (∫ t in (0:ℝ)..1, kernel a x t) =
      x * Real.log x - x * Real.log a - (x-a) := by
  rcases hx.eq_or_lt with e | h
  · subst x; simp [kernel]
  let F := fun t : ℝ => x * Real.log (a+t*(x-a)) - t*(x-a)
  have der (t : ℝ) (ht : t ∈ Set.uIcc (0:ℝ) 1) : HasDerivAt F (kernel a x t) t := by
    have hpos := denom_pos ha h ht
    have hp := (hasDerivAt_id' t).mul_const (x-a)
    have hl := ((hp.const_add a).log hpos.ne').const_mul x
    unfold F
    convert hl.sub hp using 1
    rw [kernel, if_neg h.ne']
    field_simp
    ring
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt der
    (kernel_continuous ha hx).intervalIntegrable]
  simp only [F, one_mul, zero_mul, add_zero, sub_zero, add_sub_cancel]
  ring

variable {ι : Type} [Fintype ι]
def gain (p : ι → ℝ) (t : ℝ) := ∑ i, atom (weight ι) t (p i)
def density (p : ι → ℝ) (t : ℝ) := ∑ i, kernel (weight ι) (p i) t
def bits (p : ι → ℝ) :=
  (Real.log (Fintype.card ι) + ∑ i, p i * Real.log (p i)) / Real.log 2

variable [Nonempty ι]

theorem weight_pos (ι : Type) [Fintype ι] [Nonempty ι] : 0 < weight ι := by
  unfold weight
  positivity

theorem density_eq (p : ι → ℝ) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    density p t = gain p t / t := by
  simp only [density, gain, Finset.sum_div, kernel_eq (weight_pos ι) ht]

theorem integrable_density {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) :
    IntervalIntegrable (density p) volume 0 1 := by
  apply ContinuousOn.intervalIntegrable
  exact continuousOn_finset_sum _ (fun i _ => kernel_continuous (weight_pos ι) (hp i))

/-- Prior integration recovers entropy deficit, including zero modes. -/
theorem integrate_gain {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    (∫ t in (0:ℝ)..1, density p t) / Real.log 2 = bits p := by
  have hcard : (Fintype.card ι : ℝ) ≠ 0 := by positivity
  have ha := weight_pos ι
  unfold bits density
  rw [intervalIntegral.integral_finset_sum (s := univ) (f := fun i => kernel (weight ι) (p i))
    (fun i _ => (kernel_continuous ha (hp i)).intervalIntegrable)]
  simp_rw [fun i => integrate_atom ha (hp i)]
  rw [sum_sub_distrib, sum_sub_distrib, sum_sub_distrib, ← sum_mul, hn,
    sum_const, card_univ, nsmul_eq_mul, weight, Real.log_inv, mul_inv_cancel₀ hcard]
  ring

end Unified
