import Unified.ChangeBasis

/-! Simultaneous unitary change of matrix coordinates.
The real-linear parameterization is conjugated along with the orbit. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

open Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]


open SymmetryOrder.Kraus (mixed)
variable {L : End ℝ (Mat I)} {A : ℝ → Mat I} {t : J → ℝ}

def rotate (u : unitaryGroup I ℂ) : Mat I ≃ₗ[ℝ] Mat I where
  toFun X := (u : Mat I)ᴴ * X * (u : Mat I)
  invFun X := (u : Mat I) * X * (u : Mat I)ᴴ
  left_inv X := by
    have k : (u : Mat I) * (u : Mat I)ᴴ = 1 := u.property.2
    dsimp only
    rw [← mul_assoc,← mul_assoc,k,one_mul,mul_assoc,k,mul_one]
  right_inv X := by
    have k : (u : Mat I)ᴴ * (u : Mat I) = 1 := u.property.1
    dsimp only
    rw [← mul_assoc,← mul_assoc,k,one_mul,mul_assoc,k,mul_one]
  map_add' X Y := by rw [mul_add,add_mul]
  map_smul' r X := by rw [Matrix.mul_smul,Matrix.smul_mul]; rfl

theorem rotate_one (u : unitaryGroup I ℂ) : rotate u 1 = 1 := by
  change (u : Mat I)ᴴ * 1 * (u : Mat I) = _
  rw [mul_one]
  exact u.property.1

theorem rotate_trace (u : unitaryGroup I ℂ) (X : Mat I) (n : ℕ) :
    (rotate u X ^ n).trace = (X ^ n).trace := by
  let w : (Mat I)ˣ := ⟨(u : Mat I)ᴴ,u,u.property.1,u.property.2⟩
  change ((↑w * X * ↑w⁻¹)^n).trace = _
  rw [Units.conj_pow,trace_units_conj]

theorem rotate_valid (u : unitaryGroup I ℂ) : Preserves (rotate u) := by
  refine ⟨fun X => ?_,rotate_trace u⟩
  have tr := rotate_trace u X 1
  rw [pow_one,pow_one] at tr
  constructor
  · intro v
    have k := v.1.mul_mul_conjTranspose_same (u : Mat I)
    change ((rotate u).symm (rotate u X)).PosSemidef at k
    rw [LinearEquiv.symm_apply_apply] at k
    exact ⟨k,by rw [← tr];exact v.2⟩
  · intro v
    exact ⟨v.1.conjTranspose_mul_mul_same (u : Mat I),by rw [tr];exact v.2⟩

theorem rotate_diag {X : Mat I} (h : X.IsHermitian) :
    rotate h.eigenvectorUnitary X = diagonal (fun i => (h.eigenvalues i : ℂ)) := by
  apply (rotate h.eigenvectorUnitary).symm.injective
  rw [LinearEquiv.symm_apply_apply]
  exact h.spectral_theorem

end Unified.Incidence
