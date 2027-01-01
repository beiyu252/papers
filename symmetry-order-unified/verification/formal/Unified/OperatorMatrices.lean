import Unified.Amplification

/-! The diagonal action preserves all the commutation relations needed
for the projection onto a joint orbit. -/
noncomputable section
namespace Unified.Amplify
open Set ContinuousLinearMap

variable {I H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

def component (i : I) : Pile I H →L[ℂ] H :=
  LinearMap.mkContinuous
    { toFun := fun x => x i
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
    1 fun x => (lp.norm_apply_le_norm (by norm_num) x i).trans_eq (one_mul _).symm

variable [DecidableEq I]

def column (j : I) : H →L[ℂ] Pile I H :=
  lp.singleContinuousLinearMap ℂ (fun _ : I => H) 2 j

theorem on_column (L : H →L[ℂ] H) (j : I) (x : H) :
    liftOp L (column j x) = column j (L x) := by
  apply lp.ext
  funext i
  change L (lp.single (E := fun _ : I => H) 2 j x i) =
    lp.single (E := fun _ : I => H) 2 j (L x) i
  by_cases h : i = j
  · subst i
    rw [lp.single_apply_self,lp.single_apply_self]
  · rw [lp.single_apply_ne _ _ _ h,lp.single_apply_ne _ _ _ h,map_zero]

def entry (P : Pile I H →L[ℂ] Pile I H) (i j : I) : H →L[ℂ] H :=
  (component i).comp (P.comp (column j))

theorem entries (L : H →L[ℂ] H) (P : Pile I H →L[ℂ] Pile I H) :
    liftOp L * P = P * liftOp L ↔ ∀ i j, L * entry P i j = entry P i j * L := by
  constructor
  · intro h i j
    apply ContinuousLinearMap.ext
    intro x
    have e : liftOp L (P (column j x)) = P (liftOp L (column j x)) :=
      DFunLike.congr_fun h (column j x)
    rw [on_column] at e
    exact congrArg (fun y : Pile I H => y i) e
  · intro h
    apply lp.ext_continuousLinearMap (by norm_num)
    intro j
    apply ContinuousLinearMap.ext
    intro x
    change liftOp L (P (column j x)) = P (liftOp L (column j x))
    rw [on_column]
    apply lp.ext
    funext i
    exact DFunLike.congr_fun (h i j) x

omit [DecidableEq I] in
theorem amplify_commutation {S : Set (H →L[ℂ] H)} {T : H →L[ℂ] H}
    (hT : T ∈ centralizer (centralizer S)) (P : Pile I H →L[ℂ] Pile I H)
    (h : ∀ L ∈ S, liftOp L * P = P * liftOp L) :
    liftOp T * P = P * liftOp T := by
  classical
  rw [entries]
  intro i j
  exact (hT _ (show entry P i j ∈ centralizer S from
    fun L hl => (entries L P).mp (h L hl) i j)).symm

end Unified.Amplify
