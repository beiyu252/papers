import Unified.ExceptionalTimes
import Unified.WindowEquivalence

/-! Uniform generic entropy sampling in fixed dimension. The null
set is taken AFTER existential quantification over every generator,
initial matrix and common reading. -/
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

open Window

variable [Nonempty I]

theorem thin (size : budget (Fintype.card I) < Fintype.card J) :
    dimH (Bad I J) < Fintype.card J :=
  lt_of_le_of_lt exceptional_dimension (by exact_mod_cast size)

theorem generic (size : budget (Fintype.card I) < Fintype.card J) :
    volume (Bad I J) = 0 ∧ Dense (Bad I J)ᶜ := by
  have h := thin size
  constructor
  · rw [← hausdorffMeasure_pi_real]
    have t : dimH (Bad I J) < ((Fintype.card J : NNReal) : ℝ≥0∞) := by simpa using h
    simpa using hausdorffMeasure_of_dimH_lt t
  · apply dense_compl_of_dimH_lt_finrank
    rwa [finrank_pi]

variable {t : J → ℝ} {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {c : ℝ} {K : Set ℝ}

omit [Fintype J] [Nonempty I] in
theorem succeeds (ok : t ∉ Bad I J) (d : Follows L A)
    (he : ∀ j, Reading (A (t j)) c) : Rigid A :=
  of_not_not fun hn => ok ⟨L,A,c,d,hn,he⟩

omit [Fintype J] in
theorem succeeds_on [Nonempty J] (ok : t ∉ Bad I J) (d : Solves L A K)
    (inc : ∀ j, t j ∈ K) (he : ∀ j, Reading (A (t j)) c) :
    ∃! B, Follows L B ∧ EqOn A B K ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  obtain ⟨j⟩ := ‹Nonempty J›
  obtain ⟨B,⟨ode,e⟩,un⟩ := d.unique ⟨t j,inc j⟩
  have hit (i) : Reading (B (t i)) c := by rw [← e (inc i)]; exact he i
  have r := succeeds ok ode hit
  refine ⟨B,⟨ode,e,?_,r⟩,fun C v => un C ⟨v.1,v.2.1⟩⟩
  have eq : entropyRead _ (r.choose (t j)) = c := (hit j).choose_spec
  exact eq ▸ constant_of_rigid r (t j)

theorem almost_every (I J : Type) [Fintype I] [DecidableEq I] [Nonempty I] [Fintype J]
    (size : budget (Fintype.card I) < Fintype.card J) :
    ∀ᵐ t : J → ℝ, ∀ (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (K : Set ℝ) (c : ℝ),
      Solves L A K → (∀ j, t j ∈ K) → (∀ j, Reading (A (t j)) c) →
      ∃! B, Follows L B ∧ EqOn A B K ∧ (∀ s, Reading (B s) c) ∧ Rigid B := by
  haveI : Nonempty J := Fintype.card_pos_iff.mp (Nat.zero_le _ |>.trans_lt size)
  have h : ∀ᵐ t : J → ℝ, t ∉ Bad I J := by
    rw [ae_iff]
    simpa using (generic size).1
  exact h.mono fun _ ok _ _ _ _ d inc he => succeeds_on ok d inc he

theorem in_open_sets (size : budget (Fintype.card I) < Fintype.card J)
    {U : J → Set ℝ} (op : ∀ j, IsOpen (U j)) (ne : ∀ j, (U j).Nonempty) :
    ∃ t : J → ℝ, (∀ j, t j ∈ U j) ∧ t ∉ Bad I J := by
  let O := {t : J → ℝ | ∀ j, t j ∈ U j}
  have o : IsOpen O := by
    rw [show O = ⋂ j, (fun t : J → ℝ => t j) ⁻¹' U j by ext; simp [O]]
    exact isOpen_iInter_of_finite fun j => (op j).preimage (continuous_apply _)
  choose t ht using ne
  obtain ⟨s,hs,ok⟩ := (generic size).2.inter_open_nonempty O o ⟨t,ht⟩
  exact ⟨s,hs,ok⟩

end Unified.Incidence
