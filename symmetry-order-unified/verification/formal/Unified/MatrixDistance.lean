import Unified.EntropyModulus

/-! Squared Hilbert–Schmidt distance. This choice avoids any
dependence on the matrix norm used by the local analytic API. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

def energy (X : Mat I) : ℝ := ∑ i, ∑ j, ‖X i j‖ ^ 2

omit [DecidableEq I] in
theorem energy_eq (X : Mat I) : energy X = (X * Xᴴ).trace.re := by
  have e (z : ℂ) : z * star z = ((‖z‖ ^ 2 : ℝ) : ℂ) :=
    (mul_comm _ _).trans (Sampling.modulus z)
  simp only [energy,trace,Matrix.diag_apply,Matrix.mul_apply,Matrix.conjTranspose_apply,e,Complex.re_sum,
    Complex.ofReal_re]

omit [DecidableEq I] in
theorem entry_bound (h : energy X ≤ δ^2) (p : 0 ≤ δ) (i j : I) :
    ‖X i j‖ ≤ δ := by
  have k : ‖X i j‖^2 ≤ ∑ l, ‖X i l‖^2 :=
    Finset.single_le_sum (f := fun l => ‖X i l‖^2) (fun _ _ => sq_nonneg _) (Finset.mem_univ j)
  have m : (∑ l, ‖X i l‖^2) ≤ energy X :=
    Finset.single_le_sum (f := fun b => ∑ l, ‖X b l‖^2)
      (fun _ _ => Finset.sum_nonneg (fun _ _ => sq_nonneg _)) (Finset.mem_univ i)
  nlinarith [k.trans (m.trans h)]

theorem distance_change (U V : unitaryGroup I ℂ) (X : Mat I) :
    energy ((U : Mat I)ᴴ * X * (V : Mat I)) = energy X := by
  have h : (U : Mat I) * (U : Mat I)ᴴ = 1 := U.property.2
  have k : (V : Mat I) * (V : Mat I)ᴴ = 1 := V.property.2
  rw [energy_eq,energy_eq,conjTranspose_mul,conjTranspose_mul,conjTranspose_conjTranspose,
    ← mul_assoc, mul_assoc _ (V : Mat I),k,mul_one,← mul_assoc,trace_mul_comm,
    ← mul_assoc,← mul_assoc,h,one_mul]

def weight (U : unitaryGroup I ℂ) (i j : I) : ℝ := ‖(U : Mat I) i j‖ ^ 2

theorem weight_row (U : unitaryGroup I ℂ) (i : I) : ∑ j, weight U i j = 1 := by
  have h : (U : Mat I) * (U : Mat I)ᴴ = 1 := U.property.2
  have e (z : ℂ) : z * star z = ((‖z‖ ^ 2 : ℝ) : ℂ) :=
    (mul_comm _ _).trans (Sampling.modulus z)
  have q := congrArg (fun X : Mat I => (X i i).re) h
  simpa only [weight,Matrix.mul_apply,conjTranspose_apply,e,Complex.re_sum,
    Complex.ofReal_re,Matrix.one_apply_eq,Complex.one_re] using q

theorem weight_column (U : unitaryGroup I ℂ) (j : I) : ∑ i, weight U i j = 1 := by
  have h : (U : Mat I)ᴴ * (U : Mat I) = 1 := U.property.1
  have q := congrArg (fun X : Mat I => (X j j).re) h
  simpa only [weight,Matrix.mul_apply,conjTranspose_apply,Sampling.modulus,Complex.re_sum,
    Complex.ofReal_re,Matrix.one_apply_eq,Complex.one_re] using q

end Unified.Nearby
