import Unified.DenseFamily

/-! A nonconstant three-dimensional analytic history for the example
with irrational fractions. -/
noncomputable section
namespace Unified.Rays
open Finset Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed Spectrum)
open scoped ComplexOrder Matrix.Norms.Operator ContDiff

abbrev M := Mat (Fin 3)

def p : Fin 3 → ℝ := ![1/2,1/6,1/3]
def U (t : ℝ) : M :=
  !![(Real.cos t:ℂ), -Real.sin t, 0; Real.sin t, Real.cos t, 0; 0, 0, 1]
def rotate (t : ℝ) := U t * SymmetryOrder.Kraus.diag p * (U t)ᴴ

theorem rotation_unitary (t : ℝ) : (U t)ᴴ * U t = 1 := by
  have e : (Real.sin t:ℂ)^2 + (Real.cos t:ℂ)^2 = 1 := by exact_mod_cast Real.sin_sq_add_cos_sq t
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;> simp [U,mul_apply,Fin.sum_univ_succ,-Complex.ofReal_sin,-Complex.ofReal_cos]
  all_goals first | linear_combination e | ring

theorem rotation_spectrum (t : ℝ) : Spectrum (rotate t) p := by
  have h := rotation_unitary t
  refine ⟨⟨?_,?_⟩,U t,h,Matrix.mul_eq_one_comm.mp h,rfl⟩
  · intro i; fin_cases i <;> norm_num [p]
  · norm_num [p,Fin.sum_univ_succ]

theorem rotation_regular : regularPath rotate := by
  refine ⟨fun t => ?_,fun t => ?_,?_,?_⟩
  · have a := (rotation_spectrum t).state
    exact ⟨a.1,by rw [a.2,Complex.one_re]⟩
  · have h : (SymmetryOrder.Kraus.diag p).PosDef := by
      apply PosDef.diagonal
      intro i
      have a : 0 < p i := by fin_cases i <;> norm_num [p]
      simpa using a
    exact h.mul_mul_conjTranspose_same
      (vecMul_injective_of_isUnit (Matrix.isUnit_of_left_inverse (rotation_unitary t)))
  · let X : M := !![1,0,0;0,1,0;0,0,0]
    let Y : M := !![0,-1,0;1,0,0;0,0,0]
    let Z : M := !![0,0,0;0,0,0;0,0,1]
    have e (t : ℝ) : U t = Real.cos t • X + Real.sin t • Y + Z := by
      ext i j
      fin_cases i <;> fin_cases j <;> simp [U,X,Y,Z,Complex.real_smul]
    unfold rotate
    simp only [e,conjTranspose_add,conjTranspose_smul,star_trivial]
    fun_prop
  · intro t
    simp [rotate,U]

theorem rotation_gain (t : ℝ) : predictionRead _ (rotation_regular.1 t) = 2/45 := by
  apply (gain_stat (rotation_spectrum t)).symm.trans
  norm_num [p,gain,atom,weight,Fin.sum_univ_succ]

theorem nonwhite (t : ℝ) : rotate t ≠ mixed (Fin 3) := by
  intro h
  have eq : (⟨_,rotation_regular.1 t⟩ : Snapshot (Fin 3)) = Limits.white _ := Subtype.ext h
  have a := (congrArg (Cuts.level true) eq).trans (Limits.level_at_white true).1
  have bad : (2:ℝ)/45 = 0 := (rotation_gain t).symm.trans a
  norm_num at bad

theorem changes : rotate 0 ≠ rotate (Real.pi/2) := by
  intro h
  have eq := congrArg (fun X : M => X 0 0) h
  norm_num [rotate,U,SymmetryOrder.Kraus.diag,p,mul_apply,Fin.sum_univ_succ,vecMul_diagonal] at eq

end Unified.Rays
