import Unified.Connections

/-! Successive comparison of smaller positive fractions. Each step
can use a different fraction and a different history. -/
noncomputable section
namespace Unified
open Finset Matrix SymmetryOrderLaw
open Cuts (dominates)
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {Γ : Paths ι}

def refines (R : Snapshot ι → Snapshot ι → Prop) : Prop :=
  ∀ X Y, R X Y → ¬dominates X Y → ¬dominates Y X →
    ∃ s : ℝ, ∃ h : s ∈ Set.Ioc (0:ℝ) 1, s < 1 ∧
      R (depolarize X s h) (depolarize Y s h)

def adaptive (Γ : Paths ι) : Prop :=
  ∃ R : Snapshot ι → Snapshot ι → Prop, (∀ X Y, onPath Γ X Y → R X Y) ∧
    (∀ X Y, R X Y → linked Γ X Y) ∧ refines R

/-- Starting at one, the partial products are strictly decreasing.
Only the requested finite initial segment is used. -/
theorem descending {R : Snapshot ι → Snapshot ι → Prop} (step : refines R)
    (sub : ∀ X Y, R X Y → linked Γ X Y) (X Y : Snapshot ι)
    (h : R X Y) (x : ¬dominates X Y) (y : ¬dominates Y X) (k : ℕ) :
    ∃ D : Finset ℝ, D.card = k ∧ (∀ r ∈ D, witnessed Γ X Y r) ∧ (0 < k → 1 ∈ D) := by
  induction k generalizing X Y with
  | zero => exact ⟨∅,rfl, by simp⟩
  | succ k ih =>
    have one : witnessed Γ X Y 1 := by
      refine ⟨⟨zero_lt_one,le_rfl⟩,?_⟩
      rw [depolarize_one,depolarize_one]
      exact sub X Y h
    by_cases z : k = 0
    · subst k
      exact ⟨{1},by simp,by simpa using one,by simp⟩
    obtain ⟨s,hs,lt,pair⟩ := step X Y h x y
    obtain ⟨D,card,all,_⟩ := ih _ _ pair (fun e => x (dominates_reflect hs e))
      (fun e => y (dominates_reflect hs e))
    let E := D.image (fun r => r*s)
    have size : E.card = k := by
      rw [show E.card = D.card from card_image_of_injective D
        (fun _ _ e => mul_right_cancel₀ hs.1.ne' e),card]
    have data (w : ℝ) (hw : w ∈ E) : w < 1 ∧ witnessed Γ X Y w := by
      obtain ⟨r,hr,rfl⟩ := mem_image.mp hw
      obtain ⟨ok,link⟩ := all r hr
      have l : r*s < 1 := (mul_le_of_le_one_left hs.1.le ok.2).trans_lt lt
      have inr : r*s ∈ Set.Ioc (0:ℝ) 1 := ⟨mul_pos ok.1 hs.1,l.le⟩
      rw [depolarize_mul X hs ok inr,depolarize_mul Y hs ok inr] at link
      exact ⟨l,inr,link⟩
    have fresh : 1 ∉ E := fun m => (data _ m).1.false
    refine ⟨insert 1 E, by rw [card_insert_of_notMem fresh,size], ?_, fun _ => mem_insert_self ..⟩
    intro r hr
    rcases mem_insert.mp hr with rfl|m
    · exact one
    · exact (data r m).2

theorem adaptive_complete (a : adaptive Γ) : completeTests Γ := by
  obtain ⟨R,inc,sub,step⟩ := a
  intro X Y xy
  by_cases x : dominates X Y
  · exact Or.inl x
  by_cases y : dominates Y X
  · exact Or.inr (Or.inl y)
  obtain ⟨D,hd,m,_⟩ := descending step sub X Y (inc X Y xy) x y (Fintype.card ι - 1)
  exact Or.inr (Or.inr ⟨D,by rw [hd,Nat.sub_add_cancel Fintype.card_pos],m⟩)

def one_step (Γ : Paths ι) (r : ℝ) : Prop :=
  ∀ γ ∈ Γ, (fun s => blend (γ s) r) ∈ Γ

theorem one_step_adaptive {r : ℝ} (hr : r ∈ Set.Ioo (0:ℝ) 1)
    (h : one_step Γ r) : adaptive Γ := by
  refine ⟨onPath Γ,fun _ _ m => m,fun x y m => .rel x y (Or.inl m),?_⟩
  rintro X Y ⟨γ,m,u,v,a,b⟩ _ _
  refine ⟨r,⟨hr.1,hr.2.le⟩,hr.2,_,h γ m,u,v,?_,?_⟩
  · exact congrArg (fun A => blend A r) a
  · exact congrArg (fun A => blend A r) b

theorem one_step_iff {r : ℝ} (hr : r ∈ Set.Ioo (0:ℝ) 1) (h : one_step Γ r) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) :=
  connected_tests (adaptive_complete (one_step_adaptive hr h))

/-- Even if the constant white path is unavailable, one may require
the test only conditionally on every visit to white being stationary. -/
def if_stationary (Γ : Paths ι) : Prop :=
  (∀ γ ∈ Γ, ∀ t, γ t = mixed ι → ∀ s, γ s = mixed ι) → completeTests Γ

theorem original_implies (cv : Convex ℝ Γ) (visit : visits Γ) : if_stationary Γ := by
  intro h
  obtain ⟨γ,m,t,w⟩ := visit
  have white : (fun _ => mixed ι) ∈ Γ := (funext (h γ m t w)) ▸ m
  apply adaptive_complete
  apply one_step_adaptive (r:=1/2) (by constructor <;> norm_num)
  intro ρ mem
  exact cv mem white (by norm_num : (0:ℝ) ≤ 1/2)
    (by norm_num : (0:ℝ) ≤ 1-1/2) (by norm_num)

theorem stationary_iff (valid : admissible Γ) (h : if_stationary Γ) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) := by
  have fix (F : Reader ι) (c : Conserved Γ F)
      (zero : F (mixed ι) (white_state ι) = 0)
      (only : ∀ A (ha : State A), F A ha = 0 → A = mixed ι) : completeTests Γ := by
    apply h
    intro γ mem t e s
    apply only _ (valid γ mem s)
    rw [c γ mem s t _ (valid γ mem t)]
    have a : ∀ X : Mat ι, X = mixed ι → ∀ hX : State X, F X hX = 0 := by
      rintro _ rfl _
      exact zero
    exact a _ e _
  have z : entropyRead (mixed ι) (white_state ι) = 0 := by
    rw [entropyRead,spectrum_deficit (white_state ι) SymmetryOrder.Kraus.mixed_spectrum,← bits_deficit]
    exact uniform_bits
  exact ⟨⟨fun c => (connected_tests (fix predictionRead c
    SymmetryOrder.Prediction.MatrixStates.white_zero (fun _ a => white_prediction a))).1.mp c,
    fun m => (iso_conserves m).1⟩,⟨fun c => (connected_tests (fix entropyRead c z
    (fun _ a => white_entropy a))).2.mp c,fun m => (iso_conserves m).2⟩⟩

end Unified
