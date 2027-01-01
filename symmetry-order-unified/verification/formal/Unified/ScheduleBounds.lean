import Unified.SamplingLowerBound

/-! Quantifiers for finite observations of entropy alone. Good
times can be required in any prescribed nonempty open sets. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]

variable [Nonempty I]

theorem prescribed {S : Set (J → ℝ)} (h : Dense Sᶜ)
    {U : J → Set ℝ} (op : ∀ j, IsOpen (U j)) (ne : ∀ j, (U j).Nonempty) :
    ∃ t : J → ℝ, (∀ j, t j ∈ U j) ∧ t ∉ S := by
  let O := {t : J → ℝ | ∀ j, t j ∈ U j}
  have o : IsOpen O := by
    rw [show O = ⋂ j, (fun t : J → ℝ => t j) ⁻¹' U j by ext; simp [O]]
    exact isOpen_iInter_of_finite fun j => (op j).preimage (continuous_apply _)
  choose t ht using ne
  obtain ⟨s,hs,ok⟩ := h.inter_open_nonempty O o ⟨t,ht⟩
  exact ⟨s,hs,ok⟩

theorem box (size : threshold (Fintype.card I) < Fintype.card J)
    {U : J → Set ℝ} (op : ∀ j, IsOpen (U j)) (ne : ∀ j, (U j).Nonempty) :
    ∃ t : J → ℝ, (∀ j, t j ∈ U j) ∧ t ∉ Bad I J :=
  prescribed (uniform_generic size).2 op ne

def Adequate (I : Type) [Fintype I] [DecidableEq I] (m : ℕ) : Prop :=
  0 < m ∧ ∀ (L : End ℝ (Mat I)) (U : Fin m → Set ℝ),
    (∀ j, IsOpen (U j)) → (∀ j, (U j).Nonempty) →
    ∃ t, (∀ j, t j ∈ U j) ∧ t ∉ BadFor L (Fin m)

theorem adequate : Adequate I (Fintype.card I ^ 2 + 1) := by
  refine ⟨Nat.succ_pos _,fun L U op ne => ?_⟩
  exact prescribed (fixed_generic L (J := Fin (Fintype.card I ^ 2 + 1))
    (by rw [Fintype.card_fin]; omega)).2 op ne

theorem necessary (hd : 2 ≤ Fintype.card I) {m : ℕ} (h : Adequate I m) :
    Fintype.card I * (Fintype.card I - 1) < m := by
  by_contra! few
  obtain ⟨L,f⟩ := Lower.lower I hd
  obtain ⟨t,_,nt⟩ := h.2 L (fun _ => univ) (fun _ => isOpen_univ) (fun _ => univ_nonempty)
  rw [f m h.1 few] at nt
  exact nt (mem_univ t)

theorem bracket (hd : 2 ≤ Fintype.card I) :
    ∃ m, Adequate I m ∧ Fintype.card I * (Fintype.card I - 1) + 1 ≤ m ∧
      m ≤ Fintype.card I ^ 2 + 1 ∧ ∀ k, Adequate I k → m ≤ k := by
  classical
  have ex : ∃ m, Adequate I m := ⟨_,adequate⟩
  exact ⟨Nat.find ex,Nat.find_spec ex,necessary hd (Nat.find_spec ex),
    Nat.find_min' ex adequate,fun _ h => Nat.find_min' ex h⟩

end Unified.Incidence
