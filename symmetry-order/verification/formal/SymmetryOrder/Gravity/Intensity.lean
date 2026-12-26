import SymmetryOrder.Gravity.Curvature
import SymmetryOrder.Gravity.Model

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Spatial

/-! # Squared angular components of the saturated curvature signal, (17)–(18) -/

open Radial Real

def sq (X : M) := trace (Xᵀ * X) / 3
def A (K : M) := trace K / 3
def residual (K : M) := K - A K • (1 : M)
def B (K : M) := √(sq (residual K))

lemma sq_entries (X : M) : sq X = (∑ i, ∑ j, X j i ^ 2) / 3 := by
  simp only [sq,Matrix.trace,Matrix.diag_apply,Matrix.mul_apply,Matrix.transpose_apply,pow_two]

lemma sq_nn (X : M) : 0 ≤ sq X := by
  rw [sq_entries]
  exact div_nonneg (Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _)
    (by norm_num)

lemma sq_scalar (X : M) (t : ℝ) : sq (t • X) = t^2 * sq X := by
  simp only [sq_entries,Matrix.smul_apply,smul_eq_mul,mul_pow,← Finset.mul_sum,mul_div_assoc]

lemma sq_I (t : ℝ) : sq (t • (1 : M)) = t^2 := by
  rw [sq_scalar]
  norm_num [sq,I]

lemma trace_residual (X : M) : trace (residual X) = 0 := by
  rw [residual,trace_sub,trace_smul,trace_one,smul_eq_mul,A]
  norm_num [I]

theorem subtract_mean (X : M) : sq (residual X) = sq X - A X^2 := by
  rw [residual,sq,sq,Matrix.transpose_sub,Matrix.transpose_smul,Matrix.transpose_one,
    Matrix.mul_sub,Matrix.sub_mul,Matrix.sub_mul,Matrix.mul_smul,Matrix.smul_mul,Matrix.smul_mul,
    Matrix.mul_smul,Matrix.one_mul,Matrix.one_mul,Matrix.mul_one]
  simp only [trace_sub,trace_smul,trace_transpose,trace_one,smul_eq_mul,A,I,Fintype.card_fin]
  push_cast
  ring

theorem orthogonal_sum (X : M) : sq (average X) + sq (X-average X) = sq X := by
  rw [haar_scalar,sq_I]
  change A X^2 + sq (residual X) = _
  rw [subtract_mean]
  ring

theorem norm_pair (K : M) :
    √(sq (average K)) = |A K| ∧ √(sq (K-average K)) = B K := by
  rw [haar_scalar,sq_I,Real.sqrt_sq_eq_abs]
  exact ⟨rfl,rfl⟩

theorem B_eq (C : Curvature) :
    B C.K = √(trace (residual C.K * residual C.K) / 3) := by
  have hs : C.Kᵀ = C.K := by
    ext i j
    exact C.symmetric j i
  simp only [B,sq,residual,Matrix.transpose_sub,hs,Matrix.transpose_smul,Matrix.transpose_one]

def g (s v : ℝ) := s^2*v / √(1+s^4*v^2)
def response (s : ℝ) (K : M) :=
  g s (A K) • (1:M) + (g s (B K)/B K) • residual K

def symmetric (s : ℝ) (K : M) := sq (average (response s K))
def ordered (s : ℝ) (K : M) := sq (response s K - average (response s K))

lemma g_sq (s v : ℝ) : g s v ^ 2 = phi (s^2*v) := by
  rw [g,div_pow,Real.sq_sqrt (by positivity),phi]
  ring

lemma response_zero (K : M) (s : ℝ) (h : B K = 0) : response s K = g s (A K) • (1:M) := by
  simp [response,h]

lemma average_signal (s : ℝ) (K : M) :
    average (response s K) = g s (A K) • (1:M) := by
  rw [haar_scalar,response,trace_add,trace_smul,trace_smul,trace_residual,trace_one]
  norm_num [I]

theorem eq18 (s : ℝ) (K : M) :
    symmetric s K = phi (s^2*|A K|) ∧ ordered s K = phi (s^2*B K) := by
  constructor
  · rw [symmetric,average_signal,sq_I,g_sq]
    simp [phi,mul_pow]
  rw [ordered,average_signal,response,add_sub_cancel_left,sq_scalar,← g_sq]
  have he : B K^2 = sq (residual K) := Real.sq_sqrt (sq_nn _)
  rw [← he,← mul_pow]
  by_cases h : B K = 0
  · simp [h,g]
  rw [div_mul_cancel₀ _ h]

theorem signal_total (s : ℝ) (K : M) :
    symmetric s K + ordered s K = sq (response s K) :=
  orthogonal_sum _

def principal (u v : ℝ) : M := Matrix.diagonal ![u,v,v]

lemma principal_A (u v : ℝ) : A (principal u v) = (u+2*v)/3 := by
  rw [A,principal,trace_diagonal,Fin.sum_univ_three]
  change (u+v+v)/3 = _
  ring

lemma principal_B (u v : ℝ) :
    B (principal u v) = √(((u-(u+2*v)/3)^2+2*(v-(u+2*v)/3)^2)/3) := by
  rw [B,subtract_mean,principal_A]
  have he : sq (principal u v) = (u*u+v*v+v*v)/3 := by
    rw [sq,principal,diagonal_transpose,diagonal_mul_diagonal,trace_diagonal,Fin.sum_univ_three]
    rfl
  rw [he]
  congr 1
  ring

end Spatial

end SymmetryOrder

end
