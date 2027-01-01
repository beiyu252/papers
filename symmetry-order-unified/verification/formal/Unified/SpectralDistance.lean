import Unified.MatrixDistance

/-! In two eigenbases the squared distance is the second moment
of the differences with respect to the squared overlaps. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

def overlap (h : X.IsHermitian) (k : Y.IsHermitian) : unitaryGroup I ℂ :=
  star h.eigenvectorUnitary * k.eigenvectorUnitary

theorem left_diag (h : X.IsHermitian) :
    (h.eigenvectorUnitary : Mat I)ᴴ * X =
      diagonal (fun i => (h.eigenvalues i : ℂ)) * (h.eigenvectorUnitary : Mat I)ᴴ := by
  let U := (h.eigenvectorUnitary : Mat I)
  have e : Uᴴ * U = 1 := h.eigenvectorUnitary.property.1
  have d : X = U * diagonal (fun i => (h.eigenvalues i : ℂ)) * Uᴴ := h.spectral_theorem
  exact (congrArg (fun T => Uᴴ * T) d).trans (by rw [← mul_assoc,← mul_assoc,e,one_mul])

theorem right_diag (h : X.IsHermitian) :
    X * (h.eigenvectorUnitary : Mat I) =
      (h.eigenvectorUnitary : Mat I) * diagonal (fun i => (h.eigenvalues i : ℂ)) := by
  let U := (h.eigenvectorUnitary : Mat I)
  have e : Uᴴ * U = 1 := h.eigenvectorUnitary.property.1
  have d : X = U * diagonal (fun i => (h.eigenvalues i : ℂ)) * Uᴴ := h.spectral_theorem
  exact (congrArg (fun T => T * U) d).trans (by rw [mul_assoc _ Uᴴ U,e,mul_one])

theorem cross_entry (h : X.IsHermitian) (k : Y.IsHermitian) (i j : I) :
    ((h.eigenvectorUnitary : Mat I)ᴴ * (X-Y) * (k.eigenvectorUnitary : Mat I)) i j =
      (overlap h k : Mat I) i j * ((h.eigenvalues i - k.eigenvalues j : ℝ) : ℂ) := by
  rw [mul_sub,sub_mul,left_diag h,mul_assoc,mul_assoc _ Y,right_diag k,
    ← mul_assoc _ (k.eigenvectorUnitary : Mat I),Matrix.sub_apply,
    diagonal_mul,mul_diagonal,Complex.ofReal_sub,mul_sub,mul_comm (h.eigenvalues i : ℂ)]
  rfl

theorem distance_formula (h : X.IsHermitian) (k : Y.IsHermitian) :
    energy (X-Y) = ∑ i, ∑ j, weight (overlap h k) i j * (h.eigenvalues i - k.eigenvalues j)^2 := by
  rw [← distance_change h.eigenvectorUnitary k.eigenvectorUnitary]
  simp only [energy,cross_entry h k,norm_mul,Complex.norm_real,Real.norm_eq_abs,mul_pow,sq_abs,weight]

end Unified.Nearby
