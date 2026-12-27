import SymmetryOrder.Directional.TightFrame

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

/-!
# Sharp stability in the seven calibrated squared distances

The errors share their zero-offset reading. Its contribution cannot
be counted as six independent errors.
-/

def Close (a b : Six ℝ → ℝ) (ε : ℝ) :=
  |a 0-b 0| ≤ ε ∧ ∀ i, |a (offset i)-b (offset i)| ≤ ε

def form (a : Six ℝ → ℝ) := decode (coordinate a)

theorem scalar_bound (a ε : ℝ) (v : Six ℝ) (h : ∀ i, |v i-3*a| ≤ 3*ε) :
    (∑ i, v i^2) ≤ 6*a*(∑ i, v i) + 54*(ε^2-a^2) := by
  have b (i : Fin 6) : v i^2 ≤ 6*a*v i + 9*(ε^2-a^2) := by
    obtain ⟨hl,hr⟩ := abs_le.mp (h i)
    nlinarith only [mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hl)]
  have e := Finset.sum_le_sum (s := Finset.univ) (fun i _ => b i)
  rw [Finset.sum_add_distrib,← Finset.mul_sum,Finset.sum_const,
    Finset.card_univ,Fintype.card_fin,nsmul_eq_mul] at e
  norm_num at e
  linarith only [e]

theorem sharp {ε : ℝ} {a b : Six ℝ → ℝ} (h : Close a b ε) :
    frobenius (form a - form b) ≤ 225/2 * ε^2 := by
  let z := a 0-b 0
  let v := fun i => coordinate a i - coordinate b i
  have he (i : Fin 6) : |v i-3*z| ≤ 3*ε := by
    rw [show v i-3*z = -3*(a (offset i)-b (offset i)) by unfold v z coordinate; ring,
      abs_mul,abs_neg,abs_of_pos (by norm_num : (0:ℝ) < 3)]
    exact mul_le_mul_of_nonneg_left (h.2 _) (by norm_num)
  have ht : z^2 ≤ ε^2 := by
    obtain ⟨hl,hr⟩ := abs_le.mp h.1
    unfold z
    nlinarith only [mul_nonneg (sub_nonneg.mpr hr) (sub_nonneg.mpr hl)]
  unfold form
  rw [norm_decode]
  change 5/4 * (∑ i, v i^2) - (∑ i, v i)^2/8 ≤ _
  linarith only [scalar_bound z ε v he,ht,sq_nonneg ((∑ i, v i)-30*z)]

def witness (ε : ℝ) : Six ℝ :=
  let b := 1/10 + 3*ε
  pack b b b b b 0

theorem saturation (ε : ℝ) (he : 0 ≤ ε) :
    ∃ x y : Six ℝ, Close (dist x) (dist y) ε ∧
      frobenius (form (dist x) - form (dist y)) = 225/2 * ε^2 := by
  let x := witness ε
  let y := witness (-ε)
  have h : dist x 0 - dist y 0 = ε := by
    simp [dist,square,six,x,y,witness]
    ring
  refine ⟨x,y,⟨by rw [h,abs_of_nonneg he],?_⟩,?_⟩
  · intro i
    have eq : dist x (offset i) - dist y (offset i) = ε - (x i-y i)/3 := by
      linarith only [diff x i,diff y i,h]
    rw [eq]
    have hb : x i - y i = 6*ε ∨ x i - y i = 0 := by
      fin_cases i <;> simp [x,y,witness] <;> left <;> ring
    rcases hb with e | e
    · rw [e,show ε-6*ε/3 = -ε by ring,abs_neg,abs_of_nonneg he]
    · rw [e,zero_div,sub_zero,abs_of_nonneg he]
  · rw [form,form,recover,recover,norm_decode,six,six]
    simp [x,y,witness]
    ring

end SymmetryOrder.Directional.Axes
