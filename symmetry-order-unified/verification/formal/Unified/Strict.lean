import Unified.Integral
import SymmetryOrder.Core

/-! Strict data processing for the one-state family under doubly stochastic
mixing. Ordering is only an alignment of the two eigenvalue lists. -/
noncomputable section
namespace Unified
open Finset Matrix SymmetryOrder.Probe

def slope (a t x : ℝ) := (1-t) * (1 - a^2/(t*x+(1-t)*a)^2)

theorem slope_le {a t x y : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (hx : 0 ≤ x) (h : x ≤ y) : slope a t x ≤ slope a t y := by
  apply mul_le_mul_of_nonneg_left _ (sub_nonneg.mpr ht.2.le)
  apply sub_le_sub_left
  exact div_le_div_of_nonneg_left (sq_nonneg _) (pow_pos (mix_pos ha hx ht) _)
    (pow_le_pow_left₀ (mix_pos ha hx ht).le
      (add_le_add_right (mul_le_mul_of_nonneg_left h ht.1.le) _) _)

theorem remainder {a t x y : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    atom a t x - atom a t y - slope a t y * (x-y) =
    t*(1-t)*a^2*(x-y)^2 / ((t*x+(1-t)*a)*(t*y+(1-t)*a)^2) := by
  have hm := mix_pos ha hx ht
  have hn := mix_pos ha hy ht
  unfold atom slope
  field_simp
  ring

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {p q : ι → ℝ} {T : Matrix ι ι ℝ}

theorem strict_gain (hp : Prob p) (hq : Prob q) (hT : T ∈ doublyStochastic ℝ ι)
    (hm : T *ᵥ p = q) (ho : Monovary q p) (hne : p ≠ q)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) : gain q t < gain p t := by
  have ha := weight_pos ι
  let d := fun i => slope (weight ι) t (q i)
  have hs := support hT hm d (fun i j hij => slope_le ha ht (hq.1 i) (ho hij))
  let r := fun i => atom (weight ι) t (p i) - atom (weight ι) t (q i) - d i * (p i - q i)
  have ht' := sub_pos.mpr ht.2
  have ht0 := ht.1
  have nn (i : ι) : 0 ≤ r i := by
    unfold r d
    rw [remainder ha ht (hp.1 i) (hq.1 i)]
    exact div_nonneg (by positivity)
      (mul_nonneg (mix_pos ha (hp.1 i) ht).le (sq_nonneg _))
  obtain ⟨i,hi⟩ := Function.ne_iff.mp hne
  have hpos : 0 < r i := by
    unfold r d
    rw [remainder ha ht (hp.1 i) (hq.1 i)]
    have hsq := sq_pos_of_ne_zero (sub_ne_zero.mpr hi)
    exact div_pos (by positivity)
      (mul_pos (mix_pos ha (hp.1 i) ht) (pow_pos (mix_pos ha (hq.1 i) ht) _))
  have hr := Finset.sum_pos' (s := univ) (f := r) (fun j _ => nn j) ⟨i,mem_univ i,hpos⟩
  simp only [r, mul_sub, sum_sub_distrib] at hr
  unfold gain
  linarith

theorem strict_bits (hp : Prob p) (hq : Prob q) (hT : T ∈ doublyStochastic ℝ ι)
    (hm : T *ᵥ p = q) (ho : Monovary q p) (hne : p ≠ q) : bits q < bits p := by
  have ip := integrable_density hp.1
  have iq := integrable_density hq.1
  have pos : ∀ t ∈ Set.Ioo (0:ℝ) 1, 0 < density p t - density q t := by
    intro t ht
    rw [density_eq p ht, density_eq q ht]
    exact sub_pos.mpr (div_lt_div_of_pos_right (strict_gain hp hq hT hm ho hne ht) ht.1)
  have e := intervalIntegral.intervalIntegral_pos_of_pos_on (ip.sub iq) pos zero_lt_one
  rw [intervalIntegral.integral_sub ip iq] at e
  rw [← integrate_gain hp.1 hp.2, ← integrate_gain hq.1 hq.2]
  exact div_lt_div_of_pos_right (sub_pos.mp e) (Real.log_pos (by norm_num))

theorem majorization_iff (hp : Prob p) (hq : Prob q) (hT : T ∈ doublyStochastic ℝ ι)
    (hm : T *ᵥ p = q) (ho : Monovary q p) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    (gain q t = gain p t ↔ p = q) ∧ (bits q = bits p ↔ p = q) := by
  by_cases e : p = q
  · rw [e]; simp
  exact ⟨⟨fun h => ((strict_gain hp hq hT hm ho e ht).ne h).elim, by rintro rfl; rfl⟩,
         ⟨fun h => ((strict_bits hp hq hT hm ho e).ne h).elim, by rintro rfl; rfl⟩⟩

end Unified
