import Unified.RecurringPattern
import SymmetryOrderLaw.Moments
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-!
Local coordinates at repeated eigenvalues. A polynomial whose derivative
interpolates a normalized block indicator reads out a block average to
first order. A linear correction makes the full derivative the identity,
even off the prescribed collision stratum.
-/
noncomputable section
namespace Unified.SpectralChart

open Polynomial Finset Filter Topology
open scoped ContDiff

theorem antiderivative (p : ℝ[X]) : ∃ q : ℝ[X], derivative q = p := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    obtain ⟨r,hr⟩ := hp
    obtain ⟨s,hs⟩ := hq
    exact ⟨r+s, by rw [map_add,hr,hs]⟩
  | monomial n c =>
    have e : ((n+1 : ℕ) : ℝ) ≠ 0 := by positivity
    exact ⟨monomial (n+1) (c / (↑(n+1 : ℕ) : ℝ)), by
      rw [derivative_monomial, Nat.add_sub_cancel, div_mul_cancel₀ _ e]⟩

theorem polynomial_analytic (p : ℝ[X]) (a : ℝ) : AnalyticAt ℝ (fun t => p.eval t) a := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq =>
    simp only [eval_add]
    exact hp.fun_add hq
  | monomial n c =>
    simp only [eval_monomial]
    exact analyticAt_const.fun_mul (analyticAt_id.pow n)

def correction (p : ℝ[X]) (r t : ℝ) : ℝ := p.eval t - (derivative p).eval r * t

theorem correction_zero (p : ℝ[X]) (r : ℝ) : HasDerivAt (correction p r) 0 r := by
  simpa only [mul_one,sub_self] using
    (p.hasDerivAt r).sub ((hasDerivAt_id' r).const_mul ((derivative p).eval r))

theorem correction_regular (p : ℝ[X]) (r : ℝ) : AnalyticAt ℝ (correction p r) r :=
  (polynomial_analytic p r).fun_sub (analyticAt_const.fun_mul analyticAt_id)

variable {I : Type} [Fintype I]

theorem polynomials (x : I → ℝ) :
    ∃ P : I → ℝ[X], ∀ y, Recurring.pattern y = Recurring.pattern x →
      ∀ i, ∑ j, (derivative (P i)).eval (x j) * y j = y i := by
  classical
  let block (i : I) := univ.filter (fun j => x j = x i)
  let w (i : I) (r : ℝ) := if r = x i then ((block i).card : ℝ)⁻¹ else 0
  choose p hp using fun i => SymmetryOrderLaw.interpolate_on (univ.image x) (w i)
  choose P hP using fun i => antiderivative (p i)
  refine ⟨P,fun y eq i => ?_⟩
  have pos : (block i).card ≠ 0 :=
    Finset.card_ne_zero.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,rfl⟩⟩
  have hn : ((block i).card : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr pos
  calc
    _ = ∑ j, if x j = x i then ((block i).card : ℝ)⁻¹ * y i else 0 := by
      apply Finset.sum_congr rfl
      intro j _
      rw [hP,hp i _ (mem_image_of_mem x (mem_univ j))]
      unfold w
      by_cases h : x j = x i
      · rw [if_pos h,if_pos h,Recurring.same eq h]
      · rw [if_neg h,if_neg h,zero_mul]
    _ = y i := by
      rw [← sum_filter,sum_const,nsmul_eq_mul,← mul_assoc]
      exact (congrArg (· * y i) (mul_inv_cancel₀ hn)).trans (one_mul _)

def chart (x : I → ℝ) (P : I → ℝ[X]) (y : I → ℝ) (i : I) : ℝ :=
  y i + ∑ j, correction (P i) (x j) (y j)

theorem regular (x : I → ℝ) (P : I → ℝ[X]) : ContDiffAt ℝ ω (chart x P) x := by
  have ap (i : I) : AnalyticAt ℝ (fun y : I → ℝ => y i) x :=
    (ContinuousLinearMap.proj i : (I → ℝ) →L[ℝ] ℝ).analyticAt x
  apply contDiffAt_pi.mpr
  intro i
  exact ((ap i).fun_add (univ.analyticAt_fun_sum
    (fun j _ => (correction_regular (P i) (x j)).comp_of_eq (ap j) rfl))).contDiffAt

theorem identity_jacobian (x : I → ℝ) (P : I → ℝ[X]) :
    HasFDerivAt (chart x P) (ContinuousLinearEquiv.refl ℝ (I → ℝ) : (I → ℝ) →L[ℝ] (I → ℝ)) x := by
  apply hasFDerivAt_pi'.mpr
  intro i
  have hc (j : I) : HasFDerivAt (𝕜 := ℝ) (fun y : I → ℝ => correction (P i) (x j) (y j)) 0 x := by
    simpa only [zero_smul] using (correction_zero (P i) (x j)).comp_hasFDerivAt x
      (hasFDerivAt_apply (𝕜 := ℝ) j x)
  have he := (hasFDerivAt_apply (𝕜 := ℝ) i x).add
    (HasFDerivAt.fun_sum (u := univ) (fun j _ => hc j))
  rw [sum_const_zero,add_zero] at he
  exact he

end Unified.SpectralChart
