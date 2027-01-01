import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.Complex.Basic

/-! Positivity of the exponential of a finite Gram kernel. The proof
uses coordinatewise polynomial powers and then the exponential series. -/
noncomputable section
namespace Unified.Coherent
open Filter Topology ComplexConjugate
open scoped BigOperators

variable {X I : Type*}

def formSum (S : Finset X) (c : X → ℂ) (K : X → X → ℂ) : ℂ :=
  ∑ x ∈ S, ∑ y ∈ S, conj (c x) * c y * K x y

def gram (M : Finset I) (z : X → I → ℂ) (x y : X) : ℂ :=
  ∑ i ∈ M, conj (z x i) * z y i

theorem gram_power (S : Finset X) (M : Finset I) (z : X → I → ℂ) (n : ℕ) (c : X → ℂ) :
    0 ≤ (formSum S c (fun x y => gram M z x y ^ n)).re := by
  induction n generalizing c with
  | zero =>
    have e : formSum S c (fun x y => gram M z x y ^ 0) =
        conj (∑ x ∈ S, c x) * (∑ x ∈ S, c x) := by
      simp only [formSum,pow_zero,mul_one,map_sum,Finset.sum_mul,Finset.mul_sum]
      exact Finset.sum_comm
    rw [e,Complex.conj_mul',← Complex.ofReal_pow,Complex.ofReal_re]
    exact sq_nonneg _
  | succ n ih =>
    have e : formSum S c (fun x y => gram M z x y ^ (n+1)) =
        ∑ i ∈ M, formSum S (fun x => c x*z x i) (fun x y => gram M z x y ^ n) := by
      unfold formSum
      rw [Finset.sum_comm (s := M)]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_comm (s := M)]
      refine Finset.sum_congr rfl fun y _ => ?_
      dsimp only
      rw [pow_succ,← mul_assoc,show gram M z x y = ∑ i ∈ M, conj (z x i) * z y i from rfl,
        Finset.mul_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [map_mul]; ring
    rw [e,Complex.re_sum]
    exact Finset.sum_nonneg fun i _ => ih _

theorem exp_gram (S : Finset X) (M : Finset I) (z : X → I → ℂ) (c : X → ℂ) :
    0 ≤ (formSum S c (fun x y => Complex.exp (gram M z x y))).re := by
  have hs (x y : X) : HasSum (fun n : ℕ =>
      conj (c x)*c y * ((n.factorial:ℂ)⁻¹ * gram M z x y ^ n))
      (conj (c x)*c y * Complex.exp (gram M z x y)) := by
    rw [Complex.exp_eq_exp_ℂ]
    exact (NormedSpace.exp_series_hasSum_exp' (𝕂 := ℂ) (gram M z x y)).mul_left _
  have sum := hasSum_sum (s := S) (fun x _ => hasSum_sum (s := S) (fun y _ => hs x y))
  apply ge_of_tendsto (Complex.continuous_re.continuousAt.tendsto.comp sum)
  apply Eventually.of_forall
  intro J
  change 0 ≤ (∑ n ∈ J, ∑ x ∈ S, ∑ y ∈ S,
    conj (c x)*c y * ((n.factorial:ℂ)⁻¹ * gram M z x y ^ n)).re
  rw [Complex.re_sum]
  apply Finset.sum_nonneg
  intro n _
  have e : (∑ x ∈ S, ∑ y ∈ S, conj (c x)*c y * ((n.factorial:ℂ)⁻¹ * gram M z x y ^ n)) =
      (((n.factorial:ℝ)⁻¹ : ℝ):ℂ) * formSum S c (fun x y => gram M z x y ^ n) := by
    simp only [formSum,Complex.ofReal_inv,Complex.ofReal_natCast,Finset.mul_sum]
    exact Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ => by ring
  rw [e,Complex.re_ofReal_mul]
  exact mul_nonneg (by positivity) (gram_power S M z n c)

end Unified.Coherent
