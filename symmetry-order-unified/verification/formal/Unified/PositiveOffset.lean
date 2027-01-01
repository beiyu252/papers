import Unified.PhaseConjugation

/-! A uniform scalar background ensures strict positivity. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

theorem shifted_positive {X : Mat I} (h : X.IsHermitian) :
    ∃ r : ℝ, 0 ≤ r ∧ (r • (1 : Mat I) + X).PosSemidef := by
  obtain ⟨m,hm⟩ := (finite_range h.eigenvalues).bddBelow
  let r := max 0 (-m)
  let D := diagonal (fun i => (h.eigenvalues i : ℂ))
  have hd : (r • (1 : Mat I) + D).PosSemidef := by
    rw [← diagonal_one,← diagonal_smul]
    unfold D
    rw [diagonal_add,posSemidef_diagonal_iff]
    intro i
    have p : 0 ≤ r + h.eigenvalues i := by
      have e : m ≤ h.eigenvalues i := hm (mem_range_self i)
      have a : -m ≤ r := le_max_right _ _
      linarith
    simp only [Pi.smul_apply,Complex.real_smul,mul_one,← Complex.ofReal_add,Complex.nonneg_iff,
      Complex.ofReal_re,Complex.ofReal_im,p,and_self]
  let U : Mat I := h.eigenvectorUnitary
  have u : U * Uᴴ = 1 := h.eigenvectorUnitary.property.2
  have e : U * D * Uᴴ = X := h.spectral_theorem.symm
  have q := hd.mul_mul_conjTranspose_same U
  rw [mul_add,add_mul,Matrix.mul_smul,Matrix.mul_one,Matrix.smul_mul,u,e] at q
  exact ⟨r,le_max_left _ _,q⟩

theorem shifted_spin {X : Mat I} (h : X.IsHermitian) :
    ∃ r : ℝ, 0 ≤ r ∧ ∀ t, (r • (1 : Mat I) + spin t X).PosSemidef := by
  obtain ⟨r,p,a⟩ := shifted_positive h
  refine ⟨r,p,fun t => ?_⟩
  have m := spin_positive a t
  rwa [map_add,map_smul,spin_one] at m

end Unified.Lower
