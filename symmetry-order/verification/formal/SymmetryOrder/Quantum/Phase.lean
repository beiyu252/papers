import SymmetryOrder.Quantum.Boundary
import SymmetryOrder.Quantum.Tomography
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus.Qubit

/-! # The phase average of the explicit qubit orbit, §2.1 -/

open Real

def Z : M := diag ![1,-1]
def phaseAverage (X : M) := mix (1/2) X (rotate Z X)
def v (θ : ℝ) : Fin 2 → ℂ := ![(cos θ:ℂ),(sin θ:ℂ)]
def rho (θ : ℝ) := vecMulVec (v θ) (star (v θ))

lemma phase_unit : Zᴴ * Z = 1 := by
  rw [Z,diag_adj,diag_mul,← diag_one]
  congr 1
  funext i
  fin_cases i <;> simp

theorem phase_average (X : M) : phaseAverage X = dephase X := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [phaseAverage,mix,rotate,Z,diag,Matrix.diagonal_mul,Matrix.mul_diagonal,
      dephase] <;> ring

theorem orbit_pure (θ : ℝ) : State (rho θ) ∧ rho θ*rho θ = rho θ := by
  have he : star (v θ) ⬝ᵥ v θ = 1 := by
    simpa [v,dotProduct,Fin.sum_univ_two,sq,-Complex.ofReal_cos,-Complex.ofReal_sin] using
      congrArg Complex.ofReal (Real.cos_sq_add_sin_sq θ)
  refine ⟨⟨posSemidef_vecMulVec_self_star _,?_⟩,?_⟩
  · rw [rho,trace_vecMulVec,dotProduct_comm,he]
  · rw [rho,vecMulVec_mul_vecMulVec,he,one_smul]

theorem phase_split (θ : ℝ) :
    size (phaseAverage (rho θ)) = 1 - sin (2*θ)^2/2 ∧
    size (rho θ-phaseAverage (rho θ)) = sin (2*θ)^2/2 := by
  have hp : size (rho θ) = 1 := by
    obtain ⟨h1,h2⟩ := orbit_pure θ
    rw [size,HS,show (rho θ)ᴴ = _ from h1.1.1,h2,h1.2,Complex.one_re]
  have ho : size (off (rho θ)) = sin (2*θ)^2/2 := by
    simp [entries,off,rho,vecMulVec,v,Fin.sum_univ_two,sin_two_mul,-Complex.ofReal_cos,-Complex.ofReal_sin]
    ring
  rw [phase_average]
  exact ⟨by
    have h := split_size (rho θ)
    rw [hp,ho] at h
    unfold dephase
    linarith,ho⟩

theorem phase_endpoints :
    size (phaseAverage (rho 0)) = 1 ∧ size (rho 0-phaseAverage (rho 0)) = 0 ∧
    size (phaseAverage (rho (π/4))) = 1/2 ∧
    size (rho (π/4)-phaseAverage (rho (π/4))) = 1/2 := by
  norm_num [(phase_split _).1,(phase_split _).2,show 2*(π/4)=π/2 by ring]

end Kraus.Qubit

end SymmetryOrder

end
