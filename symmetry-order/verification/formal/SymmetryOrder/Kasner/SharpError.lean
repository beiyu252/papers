import SymmetryOrder.Kasner.Precision

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner.Noise

/-!
# A matching lower bound for every sufficiently small error

Two distinct predictions fit a common record at every setting. The
separation persists even if both gains are returned for all times.
-/

open Leaf (A B)

def floorFactor (G : ℝ) := (√π)^3/G * (B 1/18)

theorem floor_pos {G : ℝ} (hg : 0 < G) : 0 < floorFactor G :=
  mul_pos (by positivity) (div_pos (Leaf.bp one_pos) (by norm_num))

theorem lower (u : Sector) (hu : 2 ≤ (u:ℝ)) {G : ℝ} (hg : 0 < G) :
    floorFactor G ≤ (u:ℝ) * (powers u).energy G 1 := by
  have ha := Leaf.ann one_pos.le
  have hb := (Leaf.bp one_pos).le
  have hx : 0 < (u:ℝ) := one_pos.trans u.property
  have hd : 0 < den u := den_pos _
  have h₀ : den u ≤ 3 * (u:ℝ)^2 := by
    unfold den
    nlinarith only [hu,mul_nonneg hx.le (sub_nonneg.mpr u.property.le)]
  have h₁ : den u^2 ≤ 9 * (u:ℝ)^4 := by
    convert pow_le_pow_left₀ hd.le h₀ 2 using 1
    ring
  have h₂ : (u:ℝ)/2 * B 1 ≤ A 1 + ((u:ℝ)-1) * B 1 := by
    linarith only [ha,mul_le_mul_of_nonneg_right hu hb]
  have h₃ := mul_le_mul
    (show (u:ℝ)^3 ≤ (u:ℝ)^2*((u:ℝ)+1) by nlinarith only [sq_nonneg (u:ℝ)])
    h₂ (by positivity) (by positivity)
  rw [coefficient,floorFactor,mul_left_comm (u:ℝ)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  field_simp
  linarith only [h₃,mul_le_mul_of_nonneg_right h₁ hb]

variable (p q : Measure Sector) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s : Time) (h : p ≠ q)
include h

theorem separation {ε G : ℝ} (he : 0 < ε) (hg : 0 < G)
    (small : 4*ε ≤ 3*saved p q s) :
    ∃ u v : Sector, fits p q s ε u ∧ fits p q s ε v ∧
      floorFactor G / 2 * √(ε/(3*saved p q s)) <
        (powers u).energy G 1 - (powers v).energy G 1 := by
  have hi := (transfer p q s s h).2.1
  let i := saved p q s
  have hp : 0 < i := hi
  have a : 2 ≤ √(3*i/ε) := by
    apply Real.le_sqrt (by norm_num) (by positivity) |>.2
    apply (le_div_iff₀ he).mpr
    change 4*ε ≤ 3*i at small
    linarith only [small]
  let u : Sector := ⟨√(3*i/ε),lt_of_lt_of_le (by norm_num) a⟩
  have hu : 2 ≤ (u:ℝ) := a
  have hu' : 0 < (u:ℝ) := one_pos.trans u.property
  have ha : 8*saved p q s < 3*ε*(u:ℝ)^2 := by
    change 8*i < 3*ε*√(3*i/ε)^2
    rw [sq_sqrt (by positivity)]
    field_simp
    linarith
  have e := (powers u).positive_energy hg one_pos
  obtain ⟨b,hb⟩ := exists_gt (max (u:ℝ) (2*common G/(powers u).energy G 1))
  have le := lt_of_le_of_lt (le_max_left _ _) hb
  let v : Sector := ⟨b,u.property.trans le⟩
  have hv : (u:ℝ) < (v:ℝ) := le
  have g : 2*common G < (v:ℝ) * (powers u).energy G 1 :=
    (div_lt_iff₀ e).mp (lt_of_le_of_lt (le_max_right _ _) hb)
  have b₂ : 2*(powers v).energy G 1 < (powers u).energy G 1 := by
    apply lt_of_mul_lt_mul_left _ (hu'.trans hv).le
    linarith only [g,shrink v hg]
  have hv' := ha.trans (mul_lt_mul_of_pos_left (pow_lt_pow_left₀ hv hu'.le
    (show 2 ≠ 0 by decide)) (show 0 < 3*ε by positivity))
  refine ⟨u,v,fit_test p q s h u ha,fit_test p q s h v hv',?_⟩
  have eq : √(ε/(3*saved p q s)) = (u:ℝ)⁻¹ := by
    change √(ε/(3*i)) = (√(3*i/ε))⁻¹
    rw [← Real.sqrt_inv,inv_div]
  rw [eq,← div_eq_mul_inv]
  apply (div_lt_iff₀ hu').mpr
  linarith only [lower u hu hg,mul_lt_mul_of_pos_left b₂ hu']

end SymmetryOrder.Kasner.Noise
