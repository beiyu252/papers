import Unified.PositiveOffset

/-! A fixed trace-zero direction with two opposite diagonal entries. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

def sign (a b i : I) : ℂ := (if i = a then 1 else 0) - (if i = b then 1 else 0)

def contrast (a b : I) := diagonal (sign a b)

theorem contrast_trace (a b : I) : (contrast a b).trace = 0 := by
  rw [contrast,trace_diagonal]
  simp [sign,Finset.sum_sub_distrib]

theorem contrast_square {a b : I} (h : a ≠ b) : ((contrast a b)^2).trace = 2 := by
  have e (i : I) : sign a b i * sign a b i =
      (if i = a then 1 else 0) + (if i = b then 1 else 0) := by
    by_cases p : i = a
    · subst i
      simp [sign,h]
    by_cases q : i = b
    · subst i
      simp [sign,h.symm]
    simp [sign,p,q]
  rw [contrast,sq,diagonal_mul_diagonal,trace_diagonal]
  simp only [e,Finset.sum_add_distrib]
  simp
  norm_num

theorem contrast_shift (a b : I) {K z : ℝ} (p : 0 ≤ K) (h : |z| ≤ K) :
    (K • (1 : Mat I) + z • contrast a b).PosSemidef := by
  rw [contrast,← diagonal_one,← diagonal_smul,← diagonal_smul,diagonal_add,
    posSemidef_diagonal_iff]
  intro i
  simp only [Pi.smul_apply,Complex.real_smul,mul_one,sign]
  obtain ⟨l,r⟩ := abs_le.mp h
  split_ifs <;> simp [Complex.nonneg_iff] <;> linarith

theorem speed_contrast (a b : I) : speed (contrast a b) = 0 := speed_diag _

theorem orthogonal (a b : I) {X : Mat I} (h : ∀ i, X i i = 0) : (X * contrast a b).trace = 0 := by
  simp [contrast,Matrix.trace,mul_diagonal,h]

end Unified.Lower
