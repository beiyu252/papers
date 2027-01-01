import Unified.SpectralDistance

/-! Cauchy–Schwarz twice for the overlap weights. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

variable (U : unitaryGroup I ℂ)

theorem average (x : I → I → ℝ) :
    ∑ i, ∑ j, weight U i j * x i j ≤ Real.sqrt (Fintype.card I) *
      Real.sqrt (∑ i, ∑ j, weight U i j * (x i j)^2) := by
  let u : I → I → ℝ := fun i j => ‖(U : Mat I) i j‖
  have h := Real.sum_mul_le_sqrt_mul_sqrt Finset.univ
    (fun e : I × I => u e.1 e.2) (fun e => u e.1 e.2 * x e.1 e.2)
  have m : ∑ i, ∑ j, weight U i j = (Fintype.card I : ℝ) := by simp [weight_row]
  have k (b c : ℝ) : b*(b*c) = b^2*c := by ring
  unfold weight at m ⊢
  simp only [Fintype.sum_prod_type,k,mul_pow,u,m] at h
  exact h

theorem discrepancy (x y : I → ℝ) :
    (∑ i, x i) - (∑ j, y j) = ∑ i, ∑ j, weight U i j * (x i - y j) := by
  simp only [mul_sub,Finset.sum_sub_distrib]
  congr 1
  · simp only [← Finset.sum_mul,weight_row,one_mul]
  · rw [Finset.sum_comm]
    simp only [← Finset.sum_mul,weight_column,one_mul]

theorem square_root_average (x : I → I → ℝ) (p : 0 ≤ δ)
    (h : ∑ i, ∑ j, weight U i j * (x i j)^2 ≤ δ^2) :
    ∑ i, ∑ j, weight U i j * Real.sqrt |x i j| ≤
      Real.sqrt (Fintype.card I) * Real.sqrt (Real.sqrt (Fintype.card I)) * Real.sqrt δ := by
  have b := average U (fun i j => |x i j|)
  simp only [sq_abs] at b
  have e := b.trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt h) (Real.sqrt_nonneg _))
  rw [Real.sqrt_sq p] at e
  have l := average U (fun i j => Real.sqrt |x i j|)
  simp only [Real.sq_sqrt (abs_nonneg _)] at l
  have w := l.trans (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt e) (Real.sqrt_nonneg _))
  rwa [Real.sqrt_mul (Real.sqrt_nonneg _),← mul_assoc] at w

end Unified.Nearby
