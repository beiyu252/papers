import Unified.PairedStates

/-! Lift a linear system of complex amplitudes into one fixed real
linear equation on the full matrix space. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type} [Fintype N] [DecidableEq N]

def side : (N → ℂ) →ₗ[ℝ] Mat (N ⊕ N) where
  toFun z := fromBlocks 0 (diagonal z) (diagonal z)ᴴ 0
  map_add' z w := by
    rw [fromBlocks_add,zero_add,diagonal_add,← conjTranspose_add,diagonal_add]
    rfl
  map_smul' r z := by
    simp only [RingHom.id_apply,fromBlocks_smul,smul_zero,diagonal_smul,
      conjTranspose_smul,star_trivial]

def extract : Mat (N ⊕ N) →ₗ[ℝ] (N → ℂ) where
  toFun X i := X (.inl i) (.inr i)
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def lift (D : (N → ℂ) →ₗ[ℝ] (N → ℂ)) :
    Mat (N ⊕ N) →ₗ[ℝ] Mat (N ⊕ N) := side.comp (D.comp extract)

theorem affine (z : N → ℂ) : pack z = scale N • ((1 + 1) + side z) := by
  have e : pair z = 1 + side z := by
    change pair z = 1 + fromBlocks 0 (diagonal z) (diagonal z)ᴴ 0
    conv_rhs => lhs; rw [← fromBlocks_one]
    rw [fromBlocks_add,add_zero,zero_add,zero_add]
    rfl
  rw [pack,e,add_assoc]

theorem evolution {z : ℝ → N → ℂ} (D : (N → ℂ) →ₗ[ℝ] (N → ℂ))
    (hz : ∀ t, HasDerivAt z (D (z t)) t) : Follows (lift D) (fun t => pack (z t)) := by
  intro t
  have e : extract (pack (z t)) = scale N • z t := funext (coordinate _)
  have d := (side.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (hz t)).const_add
    (1 + 1 : Mat (N ⊕ N))
  change HasDerivAt (fun t => pack (z t)) (side (D (extract (pack (z t))))) t
  rw [e,map_smul,map_smul]
  simp only [affine]
  exact d.const_smul (scale N)

end Unified.Sampling
