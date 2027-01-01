import Unified.OperatorMatrices

/-! Bicommutant approximation on a square-summable family of vectors.
No separability or bounded net hypothesis enters the argument. -/
noncomputable section
namespace Unified.Amplify
open Set ContinuousLinearMap
open scoped ComplexInnerProductSpace

variable {I H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

def orbitMap (x : Pile I H) : (H →L[ℂ] H) →ₗ[ℂ] Pile I H where
  toFun L := liftOp L x
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

variable (S : StarSubalgebra ℂ (H →L[ℂ] H)) (x : Pile I H)

def cyclic := (S.toSubalgebra.toSubmodule.map (orbitMap x)).topologicalClosure

theorem orbit_closed :
    (cyclic S x : Set (Pile I H)) = closure ((fun L => liftOp L x) '' (S : Set _)) := rfl

theorem generates : x ∈ cyclic S x := by
  rw [← SetLike.mem_coe,orbit_closed]
  exact subset_closure ⟨1,S.one_mem,rfl⟩

theorem stable {L : H →L[ℂ] H} (hl : L ∈ S) {y : Pile I H} (hy : y ∈ cyclic S x) :
    liftOp L y ∈ cyclic S x := by
  rw [← SetLike.mem_coe,orbit_closed] at hy ⊢
  apply MapsTo.closure (f := liftOp L) _ (liftOp L).continuous hy
  rintro _ ⟨T,hT,rfl⟩
  exact ⟨L*T,S.mul_mem hl hT,rfl⟩

theorem complete_cyclic : CompleteSpace (cyclic S x) := by
  have cl : IsClosed (cyclic S x : Set (Pile I H)) := Submodule.isClosed_topologicalClosure _
  exact cl.isComplete.completeSpace_coe

attribute [local instance] complete_cyclic

theorem commutes (L : H →L[ℂ] H) (hl : L ∈ S) :
    liftOp L * (cyclic S x).starProjection = (cyclic S x).starProjection * liftOp L := by
  apply ContinuousLinearMap.ext
  intro y
  symm
  apply Submodule.eq_starProjection_of_mem_orthogonal
  · exact stable S x hl ((cyclic S x).starProjection_apply_mem y)
  change liftOp L y - liftOp L ((cyclic S x).starProjection y) ∈ (cyclic S x)ᗮ
  rw [← map_sub,Submodule.mem_orthogonal]
  intro z hz
  rw [adjoint_lift]
  exact (Submodule.mem_orthogonal _ _).mp ((cyclic S x).sub_starProjection_mem_orthogonal y) _
    (stable S x (star_mem hl) hz)

theorem joint_approximation {T : H →L[ℂ] H} (hT : T ∈ centralizer (centralizer (S : Set _))) :
    liftOp T x ∈ closure ((fun L => liftOp L x) '' (S : Set _)) := by
  rw [← orbit_closed,SetLike.mem_coe,← Submodule.starProjection_eq_self_iff]
  have eq := amplify_commutation hT (cyclic S x).starProjection (commutes S x)
  have h : liftOp T ((cyclic S x).starProjection x) =
      (cyclic S x).starProjection (liftOp T x) := DFunLike.congr_fun eq x
  rw [(cyclic S x).starProjection_eq_self_iff.mpr (generates S x)] at h
  exact h.symm

end Unified.Amplify
