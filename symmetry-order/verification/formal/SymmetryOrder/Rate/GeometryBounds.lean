import SymmetryOrder.Rate.Components
import SymmetryOrder.Rate.Bounds

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

theorem cubic {z : ℝ} (h : |z| ≤ 1/200) :
    97/100 ≤ B z ∧ B z ≤ 103/100 ∧ |Bq z| ≤ 6 ∧ |Bp z| ≤ 6 ∧ |5+9*z| ≤ 6 := by
  obtain ⟨hl,hu⟩ := abs_le.mp h
  have hs := abs_le.mp (sq h)
  have hw : |1+z| ≤ 201/200 := abs_le.mpr ⟨by linarith,by linarith⟩
  have hm : |5+9*z| ≤ 51/10 := abs_le.mpr ⟨by linarith,by linarith⟩
  have hq : |Bq z| ≤ 6 := by
    rw [Bq,abs_le]
    constructor <;> linarith
  have v := abs_le.mp (prod h hq)
  rw [← polynomial] at v
  exact ⟨by linarith,by linarith,hq,(prod hw hm).trans (by norm_num),hm.trans (by norm_num)⟩

theorem square_near {a : ℝ} (h : near a) : 99/100 ≤ a^2 ∧ a^2 ≤ 1011/1000 := by
  have he := interval h.1 h.2 h.1 h.2 (by norm_num)
  rw [← pow_two] at he
  constructor <;> linarith

variable {ε : P} (h : small ε)
include h

theorem angular_band (t x : ℝ) : 17/20 ≤ kt ε t x ∧ kt ε t x ≤ 23/20 := by
  have a := times h t
  have w := points h t x
  have b := cubic (z := y ε t x) w.2.2.2
  have p : |B (y ε t x)+1| ≤ 203/100 := abs_le.mpr ⟨by linarith [b.1],by linarith [b.2.1]⟩
  have q := abs_le.mp (prod (prod a.2.2.2.1 b.2.2.1) p)
  have c := interval b.1 b.2.1 b.1 b.2.1 (by norm_num)
  rw [← pow_two] at c
  have g : 879/1000 ≤ B (y ε t x)^2 - f ε t*Bq (y ε t x)*(B (y ε t x)+1) ∧
      B (y ε t x)^2 - f ε t*Bq (y ε t x)*(B (y ε t x)+1) ≤ 1122/1000 := by
    constructor <;> linarith only [q.1,q.2,c.1,c.2]
  have a' := square_near a.1
  have w' := square_near w.1
  have d := interval a'.1 a'.2 w'.1 w'.2 (by norm_num)
  have e := quotient g d (by norm_num) (by norm_num)
  unfold kt
  exact ⟨le_trans (by norm_num) e.1,le_trans e.2 (by norm_num)⟩

theorem radial_band (t x : ℝ) : 17/20 ≤ kr ε t x ∧ kr ε t x ≤ 23/20 := by
  have a := times h t
  have w := points h t x
  have b := cubic (z := y ε t x) w.2.2.2
  have v := abs_le.mp (prod (prod (prod (by norm_num : |(2:ℝ)| ≤ 2) a.2.2.2.1)
    (sq (abs_cos_le_one x))) b.2.2.2.1)
  norm_num at v
  let m := B (y ε t x)-2*f ε t*cos x^2*Bp (y ε t x)
  have g : 91/100 ≤ m ∧ m ≤ 109/100 := by
    unfold m
    constructor <;> linarith only [v.1,v.2,b.1,b.2.1]
  have f : 199/200*(91/100) ≤ W ε t x*m ∧ W ε t x*m ≤ 201/200*(109/100) :=
    ⟨mul_le_mul w.1.1 g.1 (by norm_num) w.2.2.1.le,
      mul_le_mul w.1.2 g.2 (le_trans (by norm_num) g.1) (by norm_num)⟩
  have d := quotient f (square_near a.1) (by norm_num) (by norm_num)
  exact ⟨le_trans (by norm_num) d.1,le_trans d.2 (by norm_num)⟩

theorem momentum_band (t x : ℝ) : |j ε t x| ≤ 1/10 := by
  have a := times h t
  have w := points h t x
  have b := cubic (z := y ε t x) w.2.2.2
  have h₁ := prod (prod (prod (prod (by norm_num : |(-2:ℝ)| ≤ 2) a.2.2.2.2.1)
    (abs_sin_le_one x)) (abs_cos_le_one x)) b.2.2.2.2
  norm_num only at h₁
  rw [j,abs_div,abs_of_pos w.2.1,div_le_iff₀ w.2.1]
  linarith only [a.1.1,h₁]

end SymmetryOrder.Rate.Shape
