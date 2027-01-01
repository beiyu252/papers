import Unified.PairedTest
import Unified.CosmicField

/-! State pairs given by square-summable vector families. Neither
norm density of the decision algebra nor existence of an optimizer
is required. Both families may live on different index sets. -/
noncomputable section
namespace Unified.Amplify
open Set Cosmos MeasureTheory

variable {I J H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  (S : StarSubalgebra ℂ (H →L[ℂ] H))

def generated : VonNeumannAlgebra H where
  toStarSubalgebra :=
    StarSubalgebra.centralizer ℂ (↑(StarSubalgebra.centralizer ℂ (S : Set (H →L[ℂ] H))) : Set (H →L[ℂ] H))
  centralizer_centralizer' := by simp

theorem generated_eq :
    (generated S : Set (H →L[ℂ] H)) = centralizer (centralizer (S : Set (H →L[ℂ] H))) := by
  have he : (StarSubalgebra.centralizer ℂ (S : Set (H →L[ℂ] H)) : Set (H →L[ℂ] H)) =
      centralizer (S : Set (H →L[ℂ] H)) := by simp
  have hs : star (centralizer (S : Set (H →L[ℂ] H))) =
      centralizer (S : Set (H →L[ℂ] H)) := by
    rw [← he]
    exact Set.ext fun L => by
      change star L ∈ StarSubalgebra.centralizer ℂ (S : Set (H →L[ℂ] H)) ↔ _
      exact star_mem_iff
  simp [generated,hs]

theorem sub_generated : (S : Set (H →L[ℂ] H)) ⊆ (generated S : Set (H →L[ℂ] H)) := by
  rw [generated_eq]
  exact subset_centralizer_centralizer

def Implements (ω : Input (H →L[ℂ] H)) (x : Pile I H) : Prop :=
  ∀ L, square ω L = ‖liftOp L x‖ ^ 2

variable {ω η : Input (H →L[ℂ] H)} {x : Pile I H} {y : Pile J H}

theorem realizes (hx : Implements ω x) (hy : Implements η y) (L : H →L[ℂ] H) :
    (quantum ω η).miss L = ‖x - (paired x y L).1‖^2 ∧
      (quantum ω η).alarm L = ‖(paired x y L).2‖^2 := by
  refine ⟨(hx (1-L)).trans ?_,hy (star L)⟩
  have e : liftOp (1-L) x = x - liftOp L x := by
    apply lp.ext
    funext i
    exact ContinuousLinearMap.sub_apply _ _ _
  rw [e]
  rfl

theorem normal_recovery (hx : Implements ω x) (hy : Implements η y) :
    Emulates (quantum ω η) (generated S) (quantum ω η) (S : Set (H →L[ℂ] H)) := by
  intro L hL ε he
  rw [generated_eq] at hL
  have cl := simultaneous x y S hL
  rw [mem_closure_iff] at cl
  let m := fun z : Pile I H × Pile J H => ‖x-z.1‖ ^ 2
  let a := fun z : Pile I H × Pile J H => ‖z.2‖ ^ 2
  have cm : Continuous m := by unfold m; fun_prop
  have ca : Continuous a := by unfold a; fun_prop
  obtain ⟨_,⟨hm,ha⟩,T,hT,rfl⟩ := cl _
    ((isOpen_lt cm (continuous_const (y := m (paired x y L) + ε))).inter
      (isOpen_lt ca (continuous_const (y := a (paired x y L) + ε))))
    ⟨lt_add_of_pos_right _ he,lt_add_of_pos_right _ he⟩
  refine ⟨T,hT,?_,?_⟩
  · rw [(realizes hx hy L).1,(realizes hx hy T).1]
    exact le_of_lt hm
  · rw [(realizes hx hy L).2,(realizes hx hy T).2]
    exact le_of_lt ha

theorem same_information (hx : Implements ω x) (hy : Implements η y) :
    let E := quantum ω η
    EqOn (profile E (S : Set (H →L[ℂ] H))) (profile E (generated S)) (Ioo 0 1) ∧
    (∀ ν, total E (S : Set (H →L[ℂ] H)) ν = total E (generated S) ν) ∧
    kosaki E (S : Set (H →L[ℂ] H)) = kosaki E (generated S) := by
  have ok := normalized ω η (S := (S : Set (H →L[ℂ] H))) (fun r =>
    (S.toSubalgebra.toSubmodule.restrictScalars ℝ).smul_mem r S.one_mem)
  have ou := normalized ω η (S := (generated S : Set (H →L[ℂ] H))) (fun r =>
    sub_generated S ((S.toSubalgebra.toSubmodule.restrictScalars ℝ).smul_mem r S.one_mem))
  obtain ⟨e,i⟩ := two_way ok ou (subset_simulation _ (sub_generated S)) (normal_recovery S hx hy)
  exact ⟨e,i,(kosaki_identity ok).trans ((i volume).trans (kosaki_identity ou).symm)⟩

end Unified.Amplify
