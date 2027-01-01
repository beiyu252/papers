import Unified.WaveCoefficients

/-! The hidden isospectral part uses only the off-diagonal
coordinates of the same system. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

def byEntry (c : I → I → ℂ) : End ℝ (Mat I) where
  toFun X := Matrix.of (fun i j => c i j * X i j)
  map_add' X Y := Matrix.ext fun i j => mul_add _ _ _
  map_smul' r X := Matrix.ext fun i j => by
    change c i j * (r • X i j) = r • (c i j * X i j)
    rw [mul_smul_comm]

def spin (t : ℝ) : End ℝ (Mat I) := byEntry (fun i j => wave (gap i j) t)
def speed : End ℝ (Mat I) := byEntry (fun i j => gap i j * Complex.I)

omit [DecidableEq I] in
theorem spin_entry (X : Mat I) (t : ℝ) (i j : I) :
    spin t X i j = wave (gap i j) t * X i j := rfl

omit [DecidableEq I] in
theorem speed_entry (X : Mat I) (i j : I) :
    speed X i j = (gap i j * Complex.I) * X i j := rfl

omit [DecidableEq I] in
theorem spin_diag (X : Mat I) (t : ℝ) (i : I) : spin t X i i = X i i := by
  rw [spin_entry,gap,sub_self,wave_zero,one_mul]

theorem speed_diag (x : I → ℂ) : speed (diagonal x) = 0 := by
  ext i j
  by_cases eq : i = j
  · subst j
    simp [speed_entry,gap]
  · simp [speed_entry,diagonal_apply_ne _ eq]

theorem speed_identity : speed (1 : Mat I) = 0 := by
  rw [← diagonal_one,speed_diag]

omit [DecidableEq I] in
theorem spin_hermitian {X : Mat I} (h : X.IsHermitian) (t : ℝ) :
    (spin t X).IsHermitian := by
  apply Matrix.ext
  intro i j
  rw [conjTranspose_apply,spin_entry,spin_entry,StarMul.star_mul,h.apply i j,
    ← wave_neg,gap,neg_sub,gap,mul_comm]

omit [DecidableEq I] in
theorem spin_follows (X : Mat I) : Follows speed (fun t => spin t X) := by
  intro t
  let h := fun r (i j : I) => spin r X i j
  let v := fun i j => speed (spin t X) i j
  have e : HasDerivAt h v t := by
    apply hasDerivAt_pi.mpr
    intro i
    apply hasDerivAt_pi.mpr
    intro j
    have z := (wave_deriv (gap i j) t).mul_const (X i j)
    simp only [h,v,speed_entry,spin_entry]
    rwa [mul_comm (wave _ t),mul_assoc] at z
  let L : (I → I → ℂ) →L[ℝ] Mat I :=
    (Matrix.ofLinearEquiv ℝ).toLinearMap.toContinuousLinearMap
  exact L.hasFDerivAt.comp_hasDerivAt t e

end Unified.Lower
