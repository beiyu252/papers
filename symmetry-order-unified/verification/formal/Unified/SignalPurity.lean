import Unified.SignalStates

/-! The second power sum contains an explicit quadratic excess.
No derivative of the entropy is used. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

variable {a b : I} {X : Mat I} {C w t z : ℝ}

theorem base_orthogonal (h : ∀ i, X i i = 0) (C t : ℝ) (a b : I) :
    (base X C t * contrast a b).trace = 0 := by
  rw [base,add_mul,Matrix.smul_mul,Matrix.one_mul,trace_add,trace_smul,contrast_trace,
    smul_zero,zero_add]
  exact orthogonal _ _ fun i => (spin_diag X t i).trans (h i)

theorem excess (h : ∀ i, X i i = 0) (ne : a ≠ b) (C t z : ℝ) :
    ((sampleState a b X C t z)^2).trace.re =
      ((reference X C t)^2).trace.re + weight I C ^ 2 * (z^2 * 2) := by
  have e := base_orthogonal h C t a b
  have r := (trace_mul_comm (contrast a b) (base X C t)).trans e
  rw [sampleState,smul_pow,trace_smul,Complex.smul_re,smul_eq_mul,
    reference,smul_pow,trace_smul,Complex.smul_re,smul_eq_mul]
  rw [sq (base _ _ _ + _),mul_add,add_mul,add_mul,← sq (base _ _ _),
    ← sq (z • contrast _ _),smul_pow,Matrix.smul_mul,Matrix.mul_smul]
  simp only [trace_add,trace_smul,r,e,contrast_square ne,smul_zero,add_zero,zero_add,
    Complex.add_re,Complex.smul_re,Complex.re_ofNat,smul_eq_mul,mul_add]

variable [Nonempty I]

theorem not_rigid (h : ∀ i, X i i = 0) (ne : a ≠ b) (p : 0 < C)
    (v : ∀ t, State (reference X C t)) (hit : amplitude X w t = 0)
    {s : ℝ} (off : amplitude X w s ≠ 0) : ¬ Rigid (orbit a b X C w) := by
  intro R
  have q := (FiniteTests.all_matches R t s).2 2
  rw [at_sample _ _ _ hit,← (FiniteTests.all_matches (reference_rigid v) t s).2 2] at q
  have j := excess h ne C s (amplitude X w s)
  rw [← orbit,q] at j
  have pos : 0 < weight I C ^ 2 * (amplitude X w s ^ 2 * 2) :=
    mul_pos (pow_pos (weight_pos p) 2) (mul_pos (sq_pos_of_ne_zero off) (by norm_num))
  exact (lt_add_of_pos_right _ pos).ne j

end Unified.Lower
