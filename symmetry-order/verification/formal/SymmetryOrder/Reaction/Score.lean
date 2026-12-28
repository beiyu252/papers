import SymmetryOrder.Reaction.Copies
import Mathlib.Analysis.Calculus.Deriv.Add

noncomputable section

open Finset

namespace SymmetryOrder.Reaction.Copies

/-!
# A polynomial response identity, valid also at the two pure endpoints
-/

variable {N : ℕ} (z : ℝ)

def diff (x : Word N) :=
  ∑ i, (∏ j ∈ univ.erase i, (1 + z*sign (x j))) * sign (x i)

def centered (x : Word N) := score x - N*z

theorem slope (x : Word N) :
    HasDerivAt (fun t => weight t x) (diff z x) z := by
  have h (i : Fin N) : HasDerivAt (fun t => 1+t*sign (x i)) (sign (x i)) z := by
    simpa only [one_mul] using ((hasDerivAt_id' z).mul_const (sign (x i))).const_add 1
  exact HasDerivAt.fun_finset_prod (u := univ) (fun i _ => h i)

theorem identity (x : Word N) : (1-z^2)*diff z x = weight z x * centered z x := by
  have e : centered z x = ∑ i, (sign (x i)-z) := by
    rw [sum_sub_distrib,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
    rfl
  rw [diff,e,mul_sum,mul_sum]
  apply sum_congr rfl
  intro i hi
  rw [weight,← mul_prod_erase _ _ hi]
  cases a : x i <;> norm_num [sign] <;> ring

theorem derivative (f : Word N → ℝ) :
    HasDerivAt (fun t => avg t f) ((∑ x, diff z x*f x)/2^N) z :=
  (HasDerivAt.fun_sum (u := univ) (fun x _ => (slope z x).mul_const (f x))).div_const _

theorem response {f : Word N → ℝ} {g : ℝ} (d : HasDerivAt (fun t => avg t f) g z) :
    avg z (fun x => centered z x * f x) = (1-z^2)*g := by
  rw [d.unique (derivative z f),avg,← mul_div_assoc,mul_sum]
  congr 1
  apply sum_congr rfl
  intro x _
  rw [← mul_assoc,← mul_assoc,identity]

theorem zero : avg z (@centered N z) = 0 := by
  simpa only [centered,one_mul,expected,sub_eq_add_neg,add_neg_cancel] using
    affine z 1 (-(N*z)) (@score N)

theorem fisher : avg z (fun x : Word N => (centered z x)^2) = (1-z^2)*N := by
  have w : HasDerivAt (fun t => avg t (@score N)) N z := by
    simp only [expected]
    simpa only [mul_one] using (hasDerivAt_id' z).const_mul (N:ℝ)
  rw [← response z w]
  have e := zero (N := N) z
  have h : ∀ x : Word N, (centered z x)^2 =
      centered z x * score x - centered z x * (N*z) := by
    intro x
    unfold centered
    ring
  simp_rw [h]
  simp only [avg,mul_sub,sum_sub_distrib,sub_div]
  simp_rw [← mul_assoc _ _ ((N:ℝ)*z)]
  rw [← sum_mul,mul_div_right_comm]
  unfold avg at e
  rw [e,zero_mul,sub_zero]

end SymmetryOrder.Reaction.Copies
