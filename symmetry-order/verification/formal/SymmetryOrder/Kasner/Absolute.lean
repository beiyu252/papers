import SymmetryOrder.Kasner.Modulus
import SymmetryOrder.Kasner.Signals

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner.Noise

/-!
# Absolute error from one reading at the unit slice

All pairs compatible with the same scalar observation are covered.
The comparison does not assume a compact prior on the Kasner parameter.
-/

open Leaf (A B)

theorem express (P : Powers) (G : ℝ) :
    P.energy G 1 = (√π)^3/G * (A 1*((X P-Z P)/2) + B 1*Z P) := by
  rw [at_one,X,Z,f]
  linear_combination -(√π)^3/G * (P.q*A 1/2) * P.trace

theorem modulus (P Q : Powers) {G : ℝ} (hg : 0 < G) :
    |P.energy G 1-Q.energy G 1| ≤ 2*common G*√|D P-D Q| := by
  obtain ⟨hx,hz⟩ := controls P Q
  let r := √|D P-D Q|
  have hr : 0 ≤ r := sqrt_nonneg _
  have ha := Leaf.ann one_pos.le
  have hb := (Leaf.bp one_pos).le
  have h : |(X P-X Q)-(Z P-Z Q)| ≤ 3*r := by
    apply (abs_sub _ _).trans
    linarith only [hx,hz]
  have h₀ : 0 < (√π)^3/G := by positivity
  have e : P.energy G 1-Q.energy G 1 = (√π)^3/G *
      (A 1/2*((X P-X Q)-(Z P-Z Q)) + B 1*(Z P-Z Q)) := by
    rw [express,express]
    ring
  rw [e,abs_mul,abs_of_pos h₀,common,mul_left_comm 2,mul_assoc]
  apply mul_le_mul_of_nonneg_left _ h₀.le
  apply (abs_add_le _ _).trans
  rw [abs_mul,abs_mul,abs_of_nonneg (div_nonneg ha (by norm_num : (0:ℝ) ≤ 2)),abs_of_nonneg hb]
  linarith only [mul_le_mul_of_nonneg_left h ha,mul_le_mul_of_nonneg_left hz hb,
    mul_nonneg ha hr,mul_nonneg hb hr]

def denom (P : Powers) := 9/5 - 4/3 * D P

theorem range (P : Powers) : 1 ≤ denom P ∧ denom P ≤ 9/5 := by
  have h := Directional.Axes.nn (Directional.Axes.read (P.probe 1 1))
  rw [P.moment,Powers.baseTerm,Powers.response] at h
  have ne : 0 < D P := by rw [base]; have := positive P; positivity
  unfold denom D
  unfold D at ne
  constructor <;> linarith only [h,ne]

theorem from_gain (P Q : Powers) {i : ℝ} (hi : 0 < i) :
    i*|D P-D Q| ≤ 243/100*|i/denom P - i/denom Q| := by
  obtain ⟨a,b⟩ := range P
  obtain ⟨c,d⟩ := range Q
  have hp := one_pos.trans_le a
  have hq := one_pos.trans_le c
  have e : (i/denom P-i/denom Q)*(denom P * denom Q) = 4/3*i*(D P-D Q) := by
    field_simp
    unfold denom
    ring
  have ha := congrArg abs e
  rw [abs_mul,abs_mul (4/3*i),abs_of_pos (mul_pos hp hq),
    abs_of_pos (by positivity : (0:ℝ) < 4/3*i)] at ha
  have k := mul_le_mul b d hq.le (by norm_num)
  linarith only [ha,mul_le_mul_of_nonneg_left k (abs_nonneg (i/denom P-i/denom Q))]

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s : Time) (h : p ≠ q)
include h

def sample (u : Sector) := (signal p q 1 u ⟨1,by norm_num⟩ 1).1

theorem unit_gain (u : Sector) : sample p q u = saved p q s / denom (powers u) := by
  rw [sample,(record p q s ⟨1,by norm_num⟩ h 1 u 1).1]
  dsimp only [Powers.response,Powers.baseTerm,denom,D]
  congr 1
  norm_num
  ring

theorem diameter {ε G : ℝ} (hg : 0 < G) (u v : Sector) (z : ℝ)
    (hu : |sample p q u-z| ≤ ε) (hv : |sample p q v-z| ≤ ε) :
    |(powers u).energy G 1 - (powers v).energy G 1| ≤
      2 * common G * √(5*ε/saved p q s) := by
  have hi := (transfer p q s s h).2.1
  have e := from_gain (powers u) (powers v) hi
  rw [← unit_gain p q s h,← unit_gain p q s h] at e
  have a := abs_sub_le (sample p q u) z (sample p q v)
  rw [abs_sub_comm z] at a
  refine (modulus _ _ hg).trans (mul_le_mul_of_nonneg_left (sqrt_le_sqrt ?_) ?_)
  · apply (le_div_iff₀ hi).mpr
    linarith only [a,e,hu,hv,abs_nonneg (sample p q u-z)]
  · exact mul_nonneg (by norm_num) (shared hg).le

end SymmetryOrder.Kasner.Noise
