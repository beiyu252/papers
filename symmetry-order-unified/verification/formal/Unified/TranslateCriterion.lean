import Unified.GlueModels

/-! A characterization in terms of local translates, requiring
no specified realization and no assumption beyond the interval. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

open SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {B C : ℝ → Mat I} {l r c d : ℝ}

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  {M : End ℝ V} {v : V} {p : V →ₗ[ℝ] Mat I}

theorem finite_patch (eq : EqOn B (output M v p) J)
    (inc : ∀ t ∈ U, ∀ h ∈ H, t+h ∈ J) : FiniteDimensional ℝ (translates B U H) := by
  let g : V →ₗ[ℝ] (U → Mat I) :=
    LinearMap.pi (fun t => p.comp (run M t.val).toLinearMap)
  have sub : translates B U H ≤ LinearMap.range g := by
    apply Submodule.span_le.mpr
    rintro _ ⟨h,hh,rfl⟩
    refine ⟨run M h v,funext fun t => ?_⟩
    change p (run M t.val (run M h v)) = B (t.val+h)
    rw [eq (inc t t.2 h hh),output,compose]
  haveI := g.finiteDimensional_range
  exact Submodule.finiteDimensional_of_le sub

theorem finite_at (eq : EqOn B (output M v p) J)
    (ha : a ∈ interior J) : FiniteAt B (interior J) a := by
  let g (x : ℝ × ℝ) := x.1 + x.2
  have c : Continuous g := continuous_fst.add continuous_snd
  have mem : g ⁻¹' interior J ∈ 𝓝 (a,0) :=
    (isOpen_interior.preimage c).mem_nhds (by simpa [g] using ha)
  obtain ⟨u,hu,k,hk,h⟩ := mem_nhds_prod_iff.mp mem
  obtain ⟨l,r,ha,i⟩ := mem_nhds_iff_exists_Ioo_subset.mp hu
  obtain ⟨s,w,h0,j⟩ := mem_nhds_iff_exists_Ioo_subset.mp hk
  have z (t) (ht : t ∈ Ioo l r) (b) (hb : b ∈ Ioo s w) :
      t+b ∈ interior J := h (show (t,b) ∈ u ×ˢ k from ⟨i ht,j hb⟩)
  exact ⟨_,_,_,_,ha,h0,z,finite_patch (eq.mono interior_subset) z⟩

def LocalRank (B : ℝ → Mat I) (J : Set ℝ) : Prop :=
  ContinuousOn B J ∧ ∀ a ∈ interior J, FiniteAt B (interior J) a

theorem criterion (hj : J.OrdConnected) (ne : J.Nontrivial) :
    LocalRank B J ↔ ∃! C, Model C ∧ EqOn B C J := by
  refine ⟨fun h => glue hj ne h.1 h.2,?_⟩
  rintro ⟨C,⟨m,eq⟩,_⟩
  refine ⟨ContinuousOn.congr (fun t _ => (m.regular t).continuousAt.continuousWithinAt)
    eq,?_⟩
  obtain ⟨n,M,v,p,rfl⟩ := m
  exact fun _ h => finite_at eq h

theorem of_solves [DecidableEq I] {L : End ℝ (Mat I)}
    (d : Window.Solves L B J) : LocalRank B J := by
  refine ⟨d.continuous,fun t ht => ?_⟩
  obtain ⟨C,⟨f,eq⟩,_⟩ := d.unique ⟨t,interior_subset ht⟩
  have k : C = output L (C 0) LinearMap.id := solution_eq_linearFlow f
  rw [k] at eq
  exact finite_at eq ht

end Unified.Realization
