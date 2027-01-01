import Unified.TestPrefix

/-! A finite test inside the window for the two kinds of vector data.
In dimensions one and two each scalar reading determines the spectrum. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

variable {I : Type} [Fintype I] [DecidableEq I]

open Window
variable {A : ℝ → Mat I} {J T : Set ℝ} {L : End ℝ (Mat I)} {b : ℝ}

theorem local_test (h : Solves L A J) (hb : b ∈ J) (sub : T ⊆ J)
    (test : Certificate L b T) (v : ∀ u ∈ J, State (A u)) (hj : J.Nontrivial)
    [Nonempty I] :
    (EOn A J v ↔ ∀ t ∈ T, Stationary L (A t)) ∧
      (EOn A J v ↔ ∀ t ∈ T, Matches (A t) (A b)) := by
  let B := through L b (A b)
  have d : Follows L B := through_follows _ _ _
  have e : EqOn A B J := h.extend hb
  have ok : ∃ u, State (B u) := ⟨b,by rw [← e hb]; exact v b hb⟩
  have iff : EOn A J v ↔ Rigid B := by
    refine ⟨?_,fun r => (readings v (iso_of_extension v e r)).1⟩
    intro he
    obtain ⟨C,⟨f,g,r⟩,_⟩ := extended h hj v he
    exact unique_at f d ((g hb).symm.trans (e hb)) ▸ r
  obtain ⟨q,s⟩ := test B d
  rw [iff]
  constructor
  · rw [q,and_iff_right ok]
    exact forall_congr' fun t => forall_congr' fun ht => by rw [e (sub ht)]
  · rw [s]
    simpa only [ok,true_and] using
      (show (∀ t ∈ T, Matches (B t) (B b)) ↔ ∀ t ∈ T, Matches (A t) (A b) from
      forall_congr' fun t => forall_congr' fun ht => by rw [e (sub ht),e hb])

theorem small_readings [Nonempty I] (hd : Fintype.card I ≤ 2)
    (h : Solves L A J) (hb : b ∈ J) (sub : T ⊆ J)
    (test : Certificate L b T) (v : ∀ u ∈ J, State (A u)) (hj : J.Nontrivial) :
    (EOn A J v ↔ ∀ t (ht : t ∈ T), entropyRead _ (v t (sub ht)) = entropyRead _ (v b hb)) ∧
    (EOn A J v ↔ ∀ t (ht : t ∈ T), predictionRead _ (v t (sub ht)) =
      predictionRead _ (v b hb)) := by
  rw [(local_test h hb sub test v hj).2]
  constructor
  · exact forall_congr' fun t => forall_congr' fun ht =>
      (matches_iff (v t (sub ht)) (v b hb)).trans (low_dimension hd _ _).2.symm
  · exact forall_congr' fun t => forall_congr' fun ht =>
      (matches_iff (v t (sub ht)) (v b hb)).trans (low_dimension hd _ _).1.symm

end Unified.FiniteTests
