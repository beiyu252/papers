import Unified.ExactExamples
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-! A real-linear periodic trajectory with constant equal-prior gain.
The two endpoints have spectra c and d from the separation examples. -/
noncomputable section
namespace Unified.Orbit
open Finset Matrix SymmetryOrderLaw Polynomial Unified.Sampling
open scoped ComplexOrder
abbrev Q := Mat (Fin 3)

def pencil (x y : ℝ) : Q :=
  !![(7:ℂ)/18, Real.sqrt 35 * (x:ℂ) / 18, Real.sqrt 14 * (y:ℂ) / 18;
     Real.sqrt 35 * (x:ℂ) / 18, 1/2, 0;
     Real.sqrt 14 * (y:ℂ) / 18, 0, 1/9]

theorem herm (x y : ℝ) : (pencil x y).IsHermitian := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [pencil]

theorem trace_one (x y : ℝ) : (pencil x y).trace.re = 1 := by
  rw [Matrix.trace, Fin.sum_univ_three]
  change ((7:ℂ)/18 + 1/2 + 1/9).re = 1
  norm_num

set_option maxHeartbeats 2400000 in
theorem shifted {x y : ℝ} (xy : x^2+y^2 = 1) :
    poly (herm x y).eigenvalues univ =
      C (x^2) * poly Examples.c univ + C (y^2) * poly Examples.d univ := by
  apply Polynomial.funext
  intro z
  have h := Matrix.eval_charpoly (pencil x y) (-(z:ℂ))
  rw [(herm x y).charpoly_eq, Fin.prod_univ_three, Matrix.det_fin_three] at h
  simp only [eval_mul, eval_sub, eval_X, eval_C] at h
  let p := (herm x y).eigenvalues
  change (-(z:ℂ) - ↑(p 0)) * (-↑z - ↑(p 1)) * (-↑z - ↑(p 2)) = _ at h
  simp [pencil, Matrix.scalar, Matrix.diagonal] at h
  have hs : (Real.sqrt 35 : ℂ)^2 = 35 := by
    exact_mod_cast Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 35)
  have ht : (Real.sqrt 14 : ℂ)^2 = 14 := by
    exact_mod_cast Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 14)
  have hv : (x:ℂ)^2 + (y:ℂ)^2 = 1 := by exact_mod_cast xy
  apply Complex.ofReal_injective
  simp [poly, Fin.prod_univ_three, Examples.c, Examples.d]
  linear_combination -h + ((z:ℂ)+1/9) * (-(x:ℂ)^2/324) * hs
    + ((z:ℂ)+1/2) * (-(y:ℂ)^2/324) * ht
    - ((z:ℂ)+7/18)*((z:ℂ)+1/2)*((z:ℂ)+1/9) * hv

theorem pos_poly {p : Fin 3 → ℝ} (hp : Examples.Valid p) {z : ℝ} (hz : 0 < z) :
    0 < (poly p univ).eval z := by
  simp only [poly, eval_prod, eval_add, eval_X, eval_C]
  exact prod_pos fun i _ => add_pos_of_pos_of_nonneg hz (hp.1 i)

theorem state {x y : ℝ} (h : x^2+y^2 = 1) : State (pencil x y) := by
  refine ⟨(herm x y).posSemidef_iff_eigenvalues_nonneg.mpr ?_, trace_one x y⟩
  intro i
  by_contra! lt
  let z := -(herm x y).eigenvalues i
  have hz : 0 < z := neg_pos.mpr lt
  have eq : (poly (herm x y).eigenvalues univ).eval z = 0 := by
    simp only [poly,eval_prod,eval_add,eval_X,eval_C]
    exact prod_eq_zero (mem_univ i) (neg_add_cancel _)
  rw [shifted h,eval_add,eval_mul,eval_mul,eval_C,eval_C] at eq
  have c := pos_poly Examples.valid.2.2.1 hz
  have d := pos_poly Examples.valid.2.2.2 hz
  have n := sq_nonneg x
  have m := sq_nonneg y
  rcases n.eq_or_lt with a|a
  · have b : 0 < y^2 := by linarith
    exact (add_pos_of_nonneg_of_pos (mul_nonneg n c.le) (mul_pos b d)).ne eq.symm
  · exact (add_pos_of_pos_of_nonneg (mul_pos a c) (mul_nonneg m d.le)).ne eq.symm

theorem resolvent {x y : ℝ} (h : x^2+y^2 = 1) :
    ∑ i, 1/((herm x y).eigenvalues i + 1/3) = 27/5 := by
  have hp : Examples.Valid (herm x y).eigenvalues := (spectral_witness (state h)).1
  apply mul_right_cancel₀ (pos_poly hp (by norm_num : (0:ℝ) < 1/3)).ne'
  rw [← log_deriv hp.1 univ (by norm_num : (0:ℝ) < 1/3),shifted h]
  simp only [derivative_add, derivative_mul, derivative_C, zero_mul, zero_add,eval_add,eval_mul,eval_C]
  have a : poly Examples.c univ = (X+C (1/9))*(X+C (1/9))*(X+C (7/9)) := by
    rw [poly, Fin.prod_univ_three]; rfl
  have b : poly Examples.d univ = (X+C 0)*(X+C (1/2))*(X+C (1/2)) := by
    rw [poly, Fin.prod_univ_three]; rfl
  rw [a,b]
  simp only [derivative_mul, derivative_X_add_C, one_mul, mul_one, eval_add, eval_mul, eval_X, eval_C]
  ring

theorem prediction {x y : ℝ} (h : x^2+y^2 = 1) :
    predictionRead _ (state h) = 1/5 := by
  have hp := (spectral_witness (state h)).1
  unfold predictionRead
  rw [← first_paper (state h), gain_shift hp.1 hp.2 (by constructor <;> norm_num)]
  have e : shift (weight (Fin 3)) (1/2) = 1/3 := by norm_num [shift,weight]
  rw [e, resolvent h]
  norm_num [weight]

theorem entropy_endpoints :
    entropyRead _ (state (x:=0) (y:=1) (by norm_num)) <
    entropyRead _ (state (x:=1) (y:=0) (by norm_num)) := by
  have e₀ : poly (herm 0 1).eigenvalues univ = poly Examples.d univ := by
    rw [shifted (by norm_num : (0:ℝ)^2+1^2 = 1)]; simp
  have e₁ : poly (herm 1 0).eigenvalues univ = poly Examples.c univ := by
    rw [shifted (by norm_num : (1:ℝ)^2+0^2 = 1)]; simp
  have e {p q : Fin 3 → ℝ} (he : poly p univ = poly q univ) : bits p = bits q := by
    unfold bits
    rw [all_statistics (powers_of_multiplicity _ _ (roots_card he)) (fun x => x * Real.log x)]
  unfold entropyRead
  rw [← bits_deficit, ← bits_deficit, e e₀, e e₁]
  exact Examples.same_gain_different_bits.2.2

end Unified.Orbit
