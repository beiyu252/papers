import Unified.DiagonalFlow

/-! A fixed real functional reads all off-diagonal phases. Absence
of repeated ordered gaps makes their amplitudes individually visible. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

def total (I : Type) [Fintype I] : Mat I →ₗ[ℝ] ℝ :=
  ∑ i, ∑ j, Complex.reCLM.toLinearMap.comp (Matrix.entryLinearMap ℝ ℂ i j)

omit [DecidableEq I] in
theorem total_eq (X : Mat I) : total I X = (∑ i, ∑ j, X i j).re := by
  simp only [total,LinearMap.sum_apply,Complex.re_sum]
  rfl

omit [DecidableEq I] in
theorem total_real {X : Mat I} (hx : X.IsHermitian) :
    (total I X : ℂ) = ∑ i, ∑ j, X i j := by
  have r : (∑ i, ∑ j, X i j).im = 0 := by
    rw [← Complex.conj_eq_iff_im]
    simp only [map_sum,starRingEnd_apply,hx.apply]
    rw [Finset.sum_comm]
  exact Complex.ext (total_eq _) r.symm

def amplitude (X : Mat I) (b t : ℝ) := total I (spin t X) + b

omit [DecidableEq I] in
theorem amplitude_zero {X : Mat I} (hx : X.IsHermitian) {b : ℝ}
    (h : ∀ t, amplitude X b t = 0) :
    ∀ i j, i ≠ j → X i j = 0 := by
  classical
  have z : (∑ k, ∑ l, X k l • harmonic (gap k l)) + (b:ℂ) • harmonic 0 = 0 := by
    funext t
    simp only [Pi.add_apply,Finset.sum_apply,Pi.smul_apply,smul_eq_mul,Pi.zero_apply]
    have e := congrArg Complex.ofReal (h t.toAdd)
    rw [amplitude,Complex.ofReal_add,total_real (spin_hermitian hx _),Complex.ofReal_zero] at e
    change (∑ k, ∑ l, X k l * wave (gap k l) t.toAdd) + b * wave 0 t.toAdd = 0
    simp only [spin_entry,mul_comm (wave _ _)] at e
    rwa [wave_zero,mul_one]
  intro i j n
  obtain ⟨f,hf⟩ := coefficient (gap i j)
  have q := congrArg f z
  simp only [map_add,map_sum,map_smul,hf,smul_eq_mul,if_neg (nonzero_gap n).symm,
    mul_zero,add_zero,map_zero] at q
  rw [Finset.sum_eq_single i] at q
  · rw [Finset.sum_eq_single j] at q
    · simpa using q
    · intro l _ ne
      rw [if_neg (fun e => ne (unique_gap n e.symm).2.symm),mul_zero]
    · simp
  · intro k _ ne
    exact Finset.sum_eq_zero fun l _ => by
      rw [if_neg (fun e => ne (unique_gap n e.symm).1.symm),mul_zero]
  · simp

omit [DecidableEq I] in
theorem amplitude_bound (X : Mat I) (b : ℝ) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ t, |amplitude X b t| ≤ K := by
  refine ⟨(∑ i, ∑ j, ‖X i j‖) + |b|,by positivity,fun t => ?_⟩
  refine (abs_add_le _ _).trans (add_le_add_right ?_ _)
  rw [total_eq]
  refine (Complex.abs_re_le_norm _).trans ((norm_sum_le _ _).trans ?_)
  apply Finset.sum_le_sum
  intro i _
  refine (norm_sum_le _ _).trans ?_
  simp only [spin_entry,norm_mul,wave_norm,one_mul,le_refl]

end Unified.Lower
