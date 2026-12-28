import SymmetryOrder.Intrinsic.Triaxial
import Mathlib.Analysis.SpecialFunctions.Sqrt

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Torus

/-!
# Sharp dilution bounds

At zero bias t times the mass is exactly constant. At positive
bias it is strictly decreasing, whereas t cubed times the mass
is strictly increasing. These conclusions use no time symmetry.
-/

def root (k D t : ℝ) := √(k^2+D/t^4)

variable {G k s t D : ℝ}

theorem above (hd : 0 < D) (ht : 0 < t) : k < root k D t :=
  (le_abs_self k).trans_lt ((sqrt_sq_eq_abs k).symm.trans_lt
    (sqrt_lt_sqrt (by positivity) (by simpa using (show 0 < D/t^4 by positivity))))

theorem positive (hg : 0 < G) (hd : 0 < D) (ht : 0 < t) : 0 < mass G k t D :=
  mul_pos (by positivity) (sub_pos.mpr (above hd ht))

theorem late (hg : 0 < G) (hk : 0 ≤ k) (hd : 0 < D) (ht : 0 < t) :
    t^3 * mass G k t D = (π^2*D/G)/(root k D t + k) := by
  have a : 0 < root k D t + k := add_pos_of_pos_of_nonneg (hk.trans_lt (above hd ht)) hk
  have e : (root k D t-k)*(root k D t+k) = D/t^4 := by
    unfold root
    linarith only [sq_sqrt (by positivity : 0 ≤ k^2+D/t^4)]
  rw [eq_div_iff a.ne',mass,← root, mul_assoc, mul_assoc (π^2*t/G),e]
  field_simp

theorem early (hg : 0 < G) (hk : 0 ≤ k) (hd : 0 < D) (ht : 0 < t) :
    t * mass G k t D = (π^2*D/G)/(√(D+(k*t^2)^2)+k*t^2) := by
  have e : √(D+(k*t^2)^2) = t^2 * root k D t := by
    rw [root,show D+(k*t^2)^2 = (t^2)^2*(k^2+D/t^4) by field_simp; ring,
      sqrt_mul (by positivity),sqrt_sq (by positivity)]
  rw [e,show t^2*root k D t+k*t^2 = t^2*(root k D t+k) by ring,
    div_mul_eq_div_div_swap,← late hg hk hd ht]
  field_simp

theorem comparison (hg : 0 < G) (hk : 0 ≤ k) (hd : 0 < D) (hs : 0 < s) (st : s < t) :
    (s/t)^3 * mass G k s D < mass G k t D ∧
    mass G k t D ≤ (s/t) * mass G k s D ∧
    mass G k t D < mass G k s D := by
  have ht := hs.trans st
  have h₁ : s^3 * mass G k s D < t^3 * mass G k t D := by
    rw [late hg hk hd hs,late hg hk hd ht]
    apply div_lt_div_of_pos_left (by positivity) (by unfold root; positivity)
    apply add_lt_add_right
    unfold root
    apply sqrt_lt_sqrt (by positivity)
    have a := pow_lt_pow_left₀ st hs.le (by decide : 4 ≠ 0)
    exact add_lt_add_left (div_lt_div_of_pos_left hd (by positivity) a) _
  have h₂ : t * mass G k t D ≤ s * mass G k s D := by
    rw [early hg hk hd ht,early hg hk hd hs]
    have a := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hs.le st.le 2) hk
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    exact add_le_add (sqrt_le_sqrt (add_le_add le_rfl (pow_le_pow_left₀ (by positivity) a 2))) a
  refine ⟨?_,?_,?_⟩
  · rw [div_pow,div_mul_eq_mul_div,div_lt_iff₀ (by positivity),mul_comm (mass G k t D)]
    exact h₁
  · rw [div_mul_eq_mul_div,le_div_iff₀ ht,mul_comm (mass G k t D)]
    exact h₂
  exact lt_of_mul_lt_mul_left (h₂.trans_lt
    (mul_lt_mul_of_pos_right st (positive (k := k) hg hd hs))) ht.le

end SymmetryOrder.Intrinsic.Torus
