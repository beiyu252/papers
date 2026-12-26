import SymmetryOrder.Rate.Shape

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

/-!
# Uniform rational estimates; no sampling of spacetime points
-/

theorem prod {a b r s : ℝ} (ha : |a| ≤ r) (hb : |b| ≤ s) : |a*b| ≤ r*s := by
  rw [abs_mul]
  exact mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha)

theorem sq {a r : ℝ} (ha : |a| ≤ r) : |a^2| ≤ r^2 := by
  rw [pow_two,pow_two]
  exact prod ha ha

theorem interval {a b r s : ℝ} (ha : a ≤ r) (hb : r ≤ b) (hc : a ≤ s) (hd : s ≤ b)
    (h : 0 ≤ a) : a^2 ≤ r*s ∧ r*s ≤ b^2 := by
  rw [pow_two,pow_two]
  exact ⟨mul_le_mul ha hc h (h.trans ha),mul_le_mul hb hd (h.trans hc) ((h.trans ha).trans hb)⟩

theorem quotient {a b l u m M : ℝ} (ha : l ≤ a ∧ a ≤ u) (hb : m ≤ b ∧ b ≤ M)
    (hl : 0 ≤ l) (hm : 0 < m) : l/M ≤ a/b ∧ a/b ≤ u/m :=
  ⟨div_le_div₀ (hl.trans ha.1) ha.1 (hm.trans_le hb.1) hb.2,
   div_le_div₀ ((hl.trans ha.1).trans ha.2) ha.2 hm hb.1⟩

def small (ε : ℝ) := 0 < ε ∧ ε ≤ 1/200
def near (r : ℝ) := 199/200 ≤ r ∧ r ≤ 201/200

variable {ε : ℝ} (h : small ε)
include h

theorem times (t : ℝ) :
    near (scale ε t) ∧ |drift ε t| ≤ 1/100 ∧ |second ε t| ≤ 1/50 ∧
    |f ε t| ≤ 1/200 ∧ |fp ε t| ≤ 1/200 ∧ |fpp ε t| ≤ 1/200 := by
  have e : |ε| ≤ 1/200 := (abs_of_pos h.1).trans_le h.2
  have a := prod e (abs_sin_le_one (2*t))
  have b := prod e (prod (by norm_num : |(2:ℝ)| ≤ 2) (abs_cos_le_one (2*t)))
  have c := prod e (prod (by norm_num : |(-4:ℝ)| ≤ 4) (abs_sin_le_one (2*t)))
  have d := prod e (abs_sin_le_one t)
  have hfp := prod e (abs_cos_le_one t)
  norm_num only at a b c d hfp
  have p := abs_le.mp a
  refine ⟨⟨?_,?_⟩,b,c,d,hfp,?_⟩
  · unfold scale
    linarith
  · unfold scale
    linarith
  · simpa [fpp] using d

theorem points (t x : ℝ) :
    near (W ε t x) ∧ 0 < scale ε t ∧ 0 < W ε t x ∧
    |f ε t * sin x^2| ≤ 1/200 := by
  have ht := times h t
  have k := prod ht.2.2.2.1 (sq (abs_sin_le_one x))
  norm_num only at k
  have p := abs_le.mp k
  refine ⟨⟨?_,?_⟩,?_,?_,k⟩
  · unfold W
    linarith
  · unfold W
    linarith
  · linarith [ht.1.1]
  · unfold W
    linarith

theorem volume (t x : ℝ) : X ε t x*R ε t x^2 = scale ε t^3*sin x^2 :=
  determinant (points h t x).2.2.1

end SymmetryOrder.Rate.Shape
