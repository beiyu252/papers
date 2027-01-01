import Unified.StrongStar

/-! Two independent square-summable input families, tested on both
sides of the same operator. -/
noncomputable section
namespace Unified.Amplify
open Set

variable {I J H : Type*} [NormedAddCommGroup H]

def together (x : Pile I H) (y : Pile J H) : Pile (I ⊕ J) H :=
  ⟨Sum.elim x y,memℓp_gen (Summable.sum _ ((lp.memℓp x).summable two_pos)
    ((lp.memℓp y).summable two_pos))⟩

variable [InnerProductSpace ℂ H]

def pickAux (f : I → J) (hf : Function.Injective f) : Pile J H →ₗ[ℂ] Pile I H where
  toFun x := ⟨x ∘ f,memℓp_gen (((lp.memℓp x).summable two_pos).comp_injective hf)⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def pick (f : I → J) (hf : Function.Injective f) : Pile J H →L[ℂ] Pile I H :=
  (pickAux f hf).mkContinuous 1 fun x => by
    rw [one_mul]
    apply lp.norm_le_of_tsum_le two_pos (norm_nonneg _)
    rw [lp.norm_rpow_eq_tsum two_pos x]
    exact Summable.tsum_le_tsum_of_inj f hf (fun _ _ => Real.rpow_nonneg (norm_nonneg _) _)
      (fun _ => le_rfl) ((lp.memℓp (pickAux f hf x)).summable two_pos)
      ((lp.memℓp x).summable two_pos)

def unpack (x : Pile (I ⊕ J) H) : Pile I H × Pile J H :=
  (pick _ Sum.inl_injective x,pick _ Sum.inr_injective x)

theorem unpack_continuous : Continuous (unpack (H := H) (I := I) (J := J)) :=
  (pick _ Sum.inl_injective).continuous.prodMk (pick _ Sum.inr_injective).continuous

variable [CompleteSpace H] (x : Pile I H) (y : Pile J H)

def paired (L : H →L[ℂ] H) := (liftOp L x,liftOp (star L) y)

theorem unpack_equal (L : H →L[ℂ] H) :
    unpack (tests Sum.isLeft (together x y) L) = paired x y L := by
  apply Prod.ext
  · apply lp.ext
    funext i
    exact (tests_at Sum.isLeft (together x y) L (Sum.inl i)).trans (if_pos rfl)
  · apply lp.ext
    funext j
    exact (tests_at Sum.isLeft (together x y) L (Sum.inr j)).trans (if_neg (by simp))

theorem simultaneous (S : StarSubalgebra ℂ (H →L[ℂ] H)) {T : H →L[ℂ] H}
    (hT : T ∈ centralizer (centralizer (S : Set _))) :
    paired x y T ∈ closure (paired x y '' (S : Set _)) := by
  rw [← unpack_equal]
  apply MapsTo.closure (f := unpack) _ unpack_continuous
    (double_approximation Sum.isLeft S hT (together x y))
  rintro _ ⟨L,hL,rfl⟩
  exact ⟨L,hL,(unpack_equal x y L).symm⟩

end Unified.Amplify
