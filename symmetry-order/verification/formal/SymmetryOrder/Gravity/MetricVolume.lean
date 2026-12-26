import SymmetryOrder.Gravity.Matter
import SymmetryOrder.Gravity.Intensity
import Mathlib.Analysis.Calculus.Deriv.Mul

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Variation

/-!
# Metric variation of the volume element for the matter models

Jacobi's formula at the identity is derived from the alternating sum.
We vary the inverse metric in an arbitrary matrix direction, so the
vanishing of the mixed terms is also tested.
-/

open Real

section
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

lemma displaced (σ : Equiv.Perm ι) (h : σ ≠ 1) (i : ι) :
    ∃ j, j ≠ i ∧ σ j ≠ j := by
  by_contra! hh
  apply h
  ext j
  by_cases hj : j = i
  · subst j
    change σ i = i
    by_contra h'
    exact h' (σ.injective (hh (σ i) h'))
  exact hh j hj

theorem jacobi (A : Matrix ι ι ℝ) :
    HasDerivAt (fun t : ℝ => (1 + t • A).det) (trace A) 0 := by
  let f := fun (σ : Equiv.Perm ι) (i : ι) (t : ℝ) =>
    (1 : Matrix ι ι ℝ) (σ i) i + t*A (σ i) i
  let g := fun (σ : Equiv.Perm ι) (i : ι) => A (σ i) i
  let D := fun σ => ∑ i, (∏ j ∈ Finset.univ.erase i, f σ j 0) • g σ i
  have hd (σ : Equiv.Perm ι) :
      HasDerivAt (fun t => ∏ i, f σ i t) (D σ) 0 := by
    refine HasDerivAt.fun_finset_prod (f := f σ) (f' := g σ) (fun i _ => ?_)
    simpa only [one_mul,f,g] using
      (((hasDerivAt_id' (0:ℝ)).mul_const (A (σ i) i)).const_add ((1:Matrix ι ι ℝ) (σ i) i))
  have hz (σ : Equiv.Perm ι) (h : σ ≠ 1) : D σ = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    obtain ⟨j,hji,hj⟩ := displaced σ h i
    rw [Finset.prod_eq_zero (Finset.mem_erase.mpr ⟨hji,Finset.mem_univ j⟩)
      (show f σ j 0 = 0 by simp [f,Matrix.one_apply,hj]),zero_smul]
  let sign := fun (σ : Equiv.Perm ι) => ((Equiv.Perm.sign σ : ℤ) : ℝ)
  have he := HasDerivAt.fun_sum (u := (Finset.univ : Finset (Equiv.Perm ι)))
    (A := fun σ t => sign σ * ∏ i, f σ i t) (A' := fun σ => sign σ * D σ)
    (fun σ _ => (hd σ).const_mul _)
  rw [Finset.sum_eq_single 1 (fun σ _ h => by rw [hz σ h,mul_zero])
    (fun h => (h (Finset.mem_univ _)).elim)] at he
  have h1 : sign 1 * D 1 = trace A := by
    have hdiag (i : ι) : f 1 i 0 = 1 := by simp [f,Matrix.one_apply]
    simp [sign,D,hdiag,g,trace]
  rw [h1] at he
  simp only [Matrix.det_apply',add_apply,Matrix.smul_apply,smul_eq_mul]
  exact he

end

abbrev Four := Matrix (Fin 4) (Fin 4) ℝ
abbrev Diag := Fin 4 → ℝ
def signature : Diag := ![-1,1,1,1]
def eta : Four := diagonal signature
def pair (B : Diag) (H : Four) := ∑ i, B i * H i i
def panel (H : Four) (t : ℝ) := (√(-(eta + t • H).det))⁻¹

lemma det_eta : eta.det = -1 := by simp [eta,det_diagonal,Fin.prod_univ_four,signature]

lemma det_variation (H : Four) :
    HasDerivAt (fun t : ℝ => -(eta + t • H).det) (pair signature H) 0 := by
  have h : eta*eta = 1 := by
    rw [eta,diagonal_mul_diagonal]
    ext i j
    fin_cases i <;> fin_cases j <;> norm_num [signature,diagonal_apply,Matrix.one_apply]
  have he : ∀ t : ℝ, -(eta + t • H).det = (1 + t • (eta * H)).det := by
    intro t
    rw [← Matrix.mul_smul,← h,← mul_add,det_mul,det_eta,neg_one_mul]
  simp_rw [he]
  have hh := jacobi (eta*H)
  simpa only [trace,diag_apply,eta,diagonal_mul,pair] using hh

theorem panel_deriv (H : Four) :
    HasDerivAt (panel H) (-(pair signature H)/2) 0 := by
  have h := ((det_variation H).sqrt (by simp [det_eta])).inv (by simp [det_eta])
  exact h.congr_deriv (by simp [det_eta,neg_div])

end Radial.Variation

end SymmetryOrder

end
