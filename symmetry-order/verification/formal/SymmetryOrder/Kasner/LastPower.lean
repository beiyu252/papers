import SymmetryOrder.Kasner.LargeSlope
import SymmetryOrder.Kasner.Limits

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Kasner.Powers

/-!
# The late-time exponent and its nonzero coefficient
-/

variable (P : Powers)

def finalExponent := (1+3*P.p)/2
def aspect (t : ℝ) := t^(P.r-P.p)

theorem aspect_pos {t : ℝ} (ht : 0 < t) : 0 < P.aspect t := Real.rpow_pos_of_pos ht _

theorem aspect_limit : Tendsto P.aspect atTop atTop :=
  tendsto_rpow_atTop (sub_pos.mpr P.order)

theorem law_factor {t : ℝ} (ht : 0 < t) :
    (P.aspect t)^2 = P.tilt t ∧
    t^P.exponent = t^P.finalExponent * (√(P.aspect t)*P.aspect t) := by
  constructor
  · rw [aspect,tilt,growth,mul_comm (2:ℝ),rpow_mul ht.le,rpow_two]
  · rw [aspect,sqrt_eq_rpow,← rpow_mul ht.le,← rpow_add ht,← rpow_add ht]
    congr 1
    unfold exponent finalExponent
    ring

theorem far :
    Tendsto (fun z => change P (z^2)/(√z*z)) atTop (𝓝 (P.r*Leaf.coeff)) := by
  have e := (Leaf.large_a.const_mul P.p).add (Leaf.large_b.const_mul (P.r-P.p))
  rw [show P.p*Leaf.coeff+(P.r-P.p)*Leaf.coeff = P.r*Leaf.coeff by ring] at e
  apply e.congr
  intro z
  unfold change
  ring

theorem coefficient (G : ℝ) :
    P.factor G * (P.r * Leaf.coeff) = (√2)^3 / G * (-P.q) * P.r := by
  have h : (√π)^3 * Leaf.coeff = (√2)^3 := by
    rw [Leaf.coeff,Real.sqrt_div (by norm_num)]
    have hp := sqrt_pos_of_pos pi_pos
    have e : √π^2 = π := sq_sqrt pi_pos.le
    have d : √(2:ℝ)^2 = 2 := sq_sqrt (by norm_num)
    field_simp
    linear_combination 2 * e - π * d
  unfold factor
  rw [← h]
  ring

theorem late_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.finalExponent) atTop
      (𝓝 ((√2)^3/G * (-P.q) * P.r)) := by
  rw [← P.coefficient]
  apply ((P.far.comp P.aspect_limit).const_mul (P.factor G)).congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
  have h := P.aspect_pos ht
  obtain ⟨hy,hf⟩ := P.law_factor ht
  dsimp only [Function.comp_def]
  rw [hy,← mul_div_assoc,← P.formula _ ht,hf,← mul_assoc,
    mul_div_cancel_right₀ _ (mul_pos (sqrt_pos_of_pos h) h).ne']

theorem late_pos {G : ℝ} (hg : 0 < G) : 0 < (√2)^3 / G * (-P.q) * P.r :=
  mul_pos (mul_pos (by positivity) (neg_pos.mpr P.neg)) P.positive

end SymmetryOrder.Kasner.Powers
