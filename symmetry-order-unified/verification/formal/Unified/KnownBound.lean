import Unified.FixedGenerator

/-! A d^2 bound for a fixed generator. The exceptional set can
depend on the generator. The larger uniform result does not. -/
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

def BadFor (L : End ℝ (Mat I)) (J : Type) : Set (J → ℝ) :=
  {t | ∃ (A : ℝ → Mat I) (c : ℝ), Follows L A ∧ ¬ Rigid A ∧ ∀ j, Reading (A (t j)) c}

variable [Nonempty I]

omit [Fintype J] in
theorem fixed_subset [Nonempty J] (L : End ℝ (Mat I)) :
    BadFor L J ⊆ exceptions (affineFault L) J ∪ restricted (fixedModel L) J := by
  rintro t ⟨A,c,d,n,h⟩
  by_cases b : t ∈ exceptions (affineFault L) J
  · exact Or.inl b
  have a := affine_from_anchor d (fun j => (h j).choose) b
  have e : curve (fixedModel L (encode (A 0),c)) = A := by
    funext s
    simpa using from_anchor d (a 0).1 (a 0).2 c s
  refine Or.inr ⟨(encode (A 0),c),?_,?_⟩
  · rwa [e]
  · rw [e]
    exact h

theorem fixed_dimension [Nonempty J] (L : End ℝ (Mat I)) :
    dimH (BadFor L J) ≤ ((Fintype.card I ^ 2 : ℕ) : ℝ≥0∞) := by
  have e : finrank ℝ (Outputs I × ℝ) = Fintype.card I ^ 2 := by
    rw [finrank_prod,finrank_self,← (zBasis I).finrank_eq,tangent_dimension]
  refine (dimH_mono (fixed_subset L)).trans ?_
  rw [dimH_union,← e]
  exact max_le (family_bound (fault_analytic L)) (restricted_bound (fixed_analytic L))

theorem fixed_generic (L : End ℝ (Mat I)) (h : Fintype.card I ^ 2 < Fintype.card J) :
    volume (BadFor L J) = 0 ∧ Dense (BadFor L J)ᶜ := by
  haveI : Nonempty J := Fintype.card_pos_iff.mp ((Nat.zero_le _).trans_lt h)
  exact null_dense (fixed_dimension L) h

omit [Fintype J] in
theorem fixed_window [Nonempty J] {L : End ℝ (Mat I)}
    {A : ℝ → Mat I} {t : J → ℝ} {K : Set ℝ} {c : ℝ}
    (ok : t ∉ BadFor L J) (d : Window.Solves L A K) (inc : ∀ j, t j ∈ K)
    (he : ∀ j, Reading (A (t j)) c) :
    ∃! B, Follows L B ∧ EqOn A B K ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨B,⟨ode,e⟩,un⟩ := d.unique ⟨t j,inc j⟩
  have hit (i) : Reading (B (t i)) c := by rw [← e (inc i)]; exact he i
  have r : Rigid B := of_not_not fun hn => ok ⟨B,c,ode,hn,hit⟩
  refine ⟨B,⟨ode,e,?_,r⟩,fun C v => un C ⟨v.1,v.2.1⟩⟩
  have eq : entropyRead _ (r.choose (t j)) = c := (hit j).choose_spec
  exact eq ▸ constant_of_rigid r (t j)

end Unified.Incidence
