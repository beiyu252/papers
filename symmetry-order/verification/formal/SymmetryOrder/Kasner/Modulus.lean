import SymmetryOrder.Kasner.Contrast

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner.Noise

/-!
# Two scalar coordinates with a global square-root modulus

The two coordinates are nonnegative. Their squares have a bounded
difference quotient in the observable determinant, including near
the two ends of the ordered sector.
-/

def f (P : Powers) := -P.q
def D (P : Powers) := -P.det
def X (P : Powers) := f P * (1+f P)
def Z (P : Powers) := f P * (P.r-P.p)

variable (P Q : Powers)

theorem positive : 0 < f P := neg_pos.mpr P.neg

theorem below : 3*f P < 1 := by
  have a : (1+f P)*(1-3*f P) = (P.r-P.p)^2 := by
    unfold f
    nlinarith only [congrArg (fun z : ℝ => z^2) P.sum,P.product]
  have b := mul_pos_iff_of_pos_left (b := 1-3*f P) (show 0 < 1+f P by have := positive P; positivity)
  apply sub_pos.mp
  apply b.mp
  rw [a]
  exact sq_pos_of_pos (sub_pos.mpr P.order)

theorem base : D P = f P^2 * (1+f P) := by
  rw [D,P.value,f]
  ring

theorem coordinates :
    X P ^ 2 = D P * (1+f P) ∧ Z P ^ 2 = D P * (1-3*f P) := by
  rw [base,X,Z,mul_pow (f P) (P.r-P.p)]
  have a : (P.r-P.p)^2 = (1+f P)*(1-3*f P) := by
    unfold f
    nlinarith only [congrArg (fun z : ℝ => z^2) P.sum,P.product]
  rw [a]
  constructor <;> ring

theorem increments (h : f Q ≤ f P) :
    0 ≤ D Q * (f P-f Q) ∧ 3*(D Q * (f P-f Q)) ≤ D P-D Q := by
  have hp := positive P
  have hq := positive Q
  have hz := sub_nonneg.mpr h
  rw [base,base]
  refine ⟨by positivity,?_⟩
  have a : 3*f Q^2 ≤ f P + f Q := by
    nlinarith only [hp.le,mul_le_mul_of_nonneg_right (below Q).le hq.le]
  linarith only [mul_le_mul_of_nonneg_right a
    (show 0 ≤ (f P-f Q)*(1+f Q) by positivity),mul_nonneg (sq_nonneg (f P)) hz]

theorem envelope (h : f Q ≤ f P) :
    |X P ^ 2 - X Q ^ 2| ≤ 2 * |D P-D Q| ∧ |Z P ^ 2 - Z Q ^ 2| ≤ |D P-D Q| := by
  obtain ⟨a,b⟩ := increments P Q h
  have hd : 0 ≤ D P-D Q := by linarith only [a,b]
  rw [(coordinates P).1,(coordinates Q).1,(coordinates P).2,(coordinates Q).2,
    abs_of_nonneg hd,abs_le,abs_le]
  have c := mul_nonneg hd (positive P).le
  have d := mul_nonneg hd (sub_nonneg.mpr (below P).le)
  constructor <;> constructor <;> linarith only [a,b,c,d,hd]

theorem unsquare {x y z : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (h : |x^2-y^2| ≤ z^2) : |x-y| ≤ z := by
  have e : (x-y)^2 ≤ z^2 := by
    rcases le_total x y with le|le
    · nlinarith only [(abs_le.mp h).1,mul_nonneg hx (sub_nonneg.mpr le)]
    · nlinarith only [(abs_le.mp h).2,mul_nonneg hy (sub_nonneg.mpr le)]
  exact le_of_sq_le_sq (by rwa [sq_abs]) hz

theorem controls :
    |X P-X Q| ≤ 2 * √|D P-D Q| ∧ |Z P-Z Q| ≤ √|D P-D Q| := by
  have e : |X P ^ 2 - X Q ^ 2| ≤ 2 * |D P-D Q| ∧
      |Z P ^ 2 - Z Q ^ 2| ≤ |D P-D Q| := by
    rcases le_total (f Q) (f P) with h|h
    · exact envelope P Q h
    · rw [abs_sub_comm (X P ^ 2),abs_sub_comm (Z P ^ 2),abs_sub_comm (D P)]
      exact envelope Q P h
  have x (S : Powers) : 0 ≤ X S := by have := positive S; unfold X; positivity
  have z (S : Powers) : 0 ≤ Z S := mul_nonneg (positive S).le (sub_nonneg.mpr S.order.le)
  constructor
  · apply unsquare (x P) (x Q) (by positivity)
    rw [mul_pow,sq_sqrt (abs_nonneg _)]
    linarith only [e.1,abs_nonneg (D P-D Q)]
  · apply unsquare (z P) (z Q) (by positivity)
    rw [sq_sqrt (abs_nonneg _)]
    exact e.2

end SymmetryOrder.Kasner.Noise
