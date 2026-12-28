import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

noncomputable section

open Finset

namespace SymmetryOrder.Reaction.Copies

/-!
# Independent preparations of a diagonal qubit

Weights are relative to the uniform distribution. Nothing in
the readout is required to be a sum of one-body observations.
-/

abbrev Word (N : ℕ) := Fin N → Bool

def sign (b : Bool) : ℝ := if b then 1 else -1

variable {N : ℕ}

def score (x : Word N) := ∑ i, sign (x i)
def weight (z : ℝ) (x : Word N) := ∏ i, (1 + z*sign (x i))
def avg (z : ℝ) (f : Word N → ℝ) := (∑ x, weight z x * f x)/2^N

theorem positive {z : ℝ} (h : |z| ≤ 1) (x : Word N) : 0 ≤ weight z x := by
  rw [abs_le] at h
  apply prod_nonneg
  intro i _
  cases e : x i <;> simp only [sign] <;> norm_num <;> linarith

theorem normalized (z : ℝ) : (∑ x : Word N, weight z x) = 2^N := by
  have e : (∑ b, (1+z*sign b)) = 2 := by simp [sign]; ring
  unfold weight
  rw [← Fintype.prod_sum (fun (_ : Fin N) (b : Bool) => 1+z*sign b)]
  simp only [e,prod_const,card_univ,Fintype.card_fin]

theorem constant (z c : ℝ) : avg z (fun _ : Word N => c) = c := by
  rw [avg,← sum_mul,normalized,mul_div_cancel_left₀ _ (by positivity)]

theorem affine (z a b : ℝ) (f : Word N → ℝ) :
    avg z (fun x => a*f x+b) = a*avg z f + b := by
  conv_rhs => rhs; rw [← constant (N := N) z b]
  unfold avg
  simp only [mul_add,sum_add_distrib,add_div]
  congr 1
  rw [← mul_div_assoc,mul_sum]
  congr 1
  apply sum_congr rfl
  intro x _
  ring

theorem bit (z : ℝ) (i : Fin N) :
    (∑ x : Word N, weight z x * sign (x i)) = 2^N * z := by
  let a := fun (j : Fin N) (b : Bool) =>
    (1+z*sign b) * if i = j then sign b else 1
  have step (j : Fin N) : (∑ b, a j b) = 2 * (if i = j then z else 1) := by
    by_cases p : i = j <;> simp [a,sign,p] <;> ring
  have k := Fintype.prod_sum a
  have w (x : Word N) : (∏ j, a j (x j)) = weight z x * sign (x i) := by
    unfold a weight
    rw [prod_mul_distrib,Fintype.prod_ite_eq i (fun j => sign (x j))]
  simp_rw [step,w] at k
  rw [prod_mul_distrib,prod_const,card_univ,Fintype.card_fin,
    Fintype.prod_ite_eq i (fun _ => z)] at k
  exact k.symm

theorem expected (z : ℝ) : avg z (@score N) = N*z := by
  simp only [avg,score,mul_sum]
  rw [sum_comm]
  simp only [bit,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  field_simp

end SymmetryOrder.Reaction.Copies
