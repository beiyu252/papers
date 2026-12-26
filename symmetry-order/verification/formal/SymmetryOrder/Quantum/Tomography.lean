import SymmetryOrder.Quantum.Overlap

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Entrywise recovery from the prescribed reference projectors -/

open Complex
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def e (i : ι) : ι → ℂ := Pi.single i 1
def basisRef (i : ι) : Mat ι := vecMulVec (e i) (star (e i))
def superpose (i j : ι) (z : ℂ) := e i + z • e j
def ref (i j : ι) (z : ℂ) := (2:ℂ)⁻¹ • vecMulVec (superpose i j z) (star (superpose i j z))

omit [Fintype ι] in
lemma star_e (i : ι) : star (e i) = e i := by
  funext k
  by_cases h : k = i
  · subst k
    simp [e]
  · simp [e,h]

lemma basis_ref (i : ι) : State (basisRef i) ∧ basisRef i * basisRef i = basisRef i := by
  have hh : star (e i) ⬝ᵥ e i = 1 := by simp [e]
  refine ⟨⟨posSemidef_vecMulVec_self_star _,?_⟩,?_⟩
  · rw [basisRef,trace_vecMulVec,dotProduct_comm,hh]
  · rw [basisRef,vecMulVec_mul_vecMulVec,hh,one_smul]

lemma ref_state {i j : ι} (h : i ≠ j) {z : ℂ} (hz : normSq z = 1) :
    State (ref i j z) ∧ ref i j z * ref i j z = ref i j z := by
  have he : star (superpose i j z) ⬝ᵥ superpose i j z = 2 := by
    simp only [superpose,star_add,star_smul,star_e,add_dotProduct,smul_dotProduct,
      dotProduct_add,dotProduct_smul,smul_eq_mul,Complex.star_def]
    simp [e,h,h.symm]
    have hh := Complex.mul_conj z
    rw [hz,Complex.ofReal_one] at hh
    linear_combination hh
  refine ⟨⟨(posSemidef_vecMulVec_self_star _).smul ?_,?_⟩,?_⟩
  · simp
  · rw [ref,trace_smul,trace_vecMulVec,dotProduct_comm,he,smul_eq_mul,inv_mul_cancel₀ (by norm_num)]
  · rw [ref,Matrix.smul_mul,Matrix.mul_smul,vecMulVec_mul_vecMulVec,he,vecMulVec_smul,
      smul_smul,smul_smul,mul_assoc,inv_mul_cancel₀ (by norm_num),mul_one]

def read (X Y : Mat ι) : ℂ :=
  ((2*detector 0 (mean X Y) - detector 0 X/2 - detector 0 Y/2 : ℝ) : ℂ)

lemma read_basis {X : Mat ι} (hx : State X) (i : ι) :
    read X (basisRef i) = X i i := by
  rw [read,← eq16 hx (basis_ref i).1,basisRef,mul_vecMulVec,trace_vecMulVec,star_e]
  simp [e]

lemma read_ref {X : Mat ι} (hx : State X) {i j : ι} (h : i ≠ j)
    {z : ℂ} (hz : normSq z = 1) :
    read X (ref i j z) = (X i i+X j j+z*X i j+conj z*X j i)/2 := by
  rw [read,← eq16 hx (ref_state h hz).1,ref,Matrix.mul_smul,trace_smul,mul_vecMulVec,
    trace_vecMulVec,dotProduct_comm]
  simp only [superpose,star_add,star_smul,star_e,add_dotProduct,smul_dotProduct,
    smul_eq_mul,star_def,Matrix.mulVec_add,Matrix.mulVec_smul]
  simp only [e,single_dotProduct,smul_eq_mul,
    mulVec_single_one,Pi.add_apply,Pi.smul_apply,Matrix.col_apply]
  have hh := Complex.mul_conj z
  rw [hz,Complex.ofReal_one] at hh
  linear_combination X j j / 2 * hh

theorem tomography {X : Mat ι} (hx : State X) {i j : ι} (h : i ≠ j) :
    let d := (read X (basisRef i)+read X (basisRef j))/2
    X i j = (read X (ref i j 1) - d) - I * (read X (ref i j I) - d) := by
  dsimp only
  rw [read_basis hx,read_basis hx,read_ref hx h (map_one _),read_ref hx h normSq_I,
    map_one,Complex.conj_I]
  linear_combination (X i j-X j i)/2 * Complex.I_sq

end Kraus

end SymmetryOrder

end
