import SymmetryOrder.Kasner.ScaleLaw

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner.Powers

/-!
# Two-sided comparison for the changing gravitational reading

The exponents come from the measured directions. The upper bound
uses the two supporting-line inequalities for the area function.
-/

variable (P : Powers) {G s t : ℝ} (hg : 0 < G) (hs : 0 < s) (h : s ≤ t)

theorem tilt_pos (hs : 0 < s) : 0 < P.tilt s := Real.rpow_pos_of_pos hs _

theorem tilt_mono (hs : 0 < s) (h : s ≤ t) : P.tilt s ≤ P.tilt t :=
  Real.rpow_le_rpow hs.le h P.growth_pos.le

theorem times (G : ℝ) {x : ℝ} (hx : 0 < x) :
    P.energy G x * x^P.decay * P.tilt x = P.factor G * change P (P.tilt x) := by
  rw [tilt,mul_assoc,← rpow_add hx,← balance,P.formula _ hx]
  rfl

include hg hs h

theorem lower :
    P.energy G s * s^P.exponent ≤ P.energy G t * t^P.exponent := by
  rw [P.formula G hs,P.formula G (hs.trans_le h)]
  exact mul_le_mul_of_nonneg_left
    (Kasner.growth P (P.tilt_pos hs).le (P.tilt_mono hs h)) (P.factor_pos hg).le

theorem upper :
    P.energy G t * t^P.decay ≤ P.energy G s * s^P.decay := by
  have ht := hs.trans_le h
  have hd := mul_le_mul_of_nonneg_left
    (ratio_bound P (P.tilt_pos hs) (P.tilt_mono hs h)) (P.factor_pos hg).le
  rw [← mul_assoc,← mul_assoc,← P.times G ht,← P.times G hs] at hd
  apply le_of_mul_le_mul_right _ (mul_pos (P.tilt_pos ht) (P.tilt_pos hs))
  convert hd using 1 <;> ring

theorem bound :
    (s/t)^P.exponent ≤ P.energy G t/P.energy G s ∧
    P.energy G t/P.energy G s ≤ (s/t)^P.decay := by
  have ht := hs.trans_le h
  rw [Real.div_rpow hs.le ht.le,Real.div_rpow hs.le ht.le,
    div_le_div_iff₀ (Real.rpow_pos_of_pos ht _) (P.positive_energy hg hs),
    div_le_div_iff₀ (P.positive_energy hg hs) (Real.rpow_pos_of_pos ht _)]
  constructor
  · linarith only [P.lower hg hs h]
  · linarith only [P.upper hg hs h]

omit hs h in
theorem decreasing : StrictAntiOn (P.energy G) (Ioi 0) := by
  intro a ha b hb hab
  have e := P.upper hg ha hab.le
  have v := mul_lt_mul_of_pos_left
    (Real.rpow_lt_rpow (le_of_lt ha) hab P.decay_pos) (P.positive_energy hg hb)
  exact lt_of_mul_lt_mul_right (v.trans_le e) (Real.rpow_pos_of_pos ha _).le

end SymmetryOrder.Kasner.Powers
