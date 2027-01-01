import Unified.MomentTests
import Unified.WindowEquivalence

/-! A test at a fixed anchor and finitely many times. It includes the
real physical condition only once. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

variable {I : Type} [Fintype I] [DecidableEq I]

open Filter Topology Window

variable {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {S T : Set ℝ} {b : ℝ}

def Certificate (L : Mat I →ₗ[ℝ] Mat I) (b : ℝ) (T : Set ℝ) : Prop :=
  ∀ A, Follows L A →
    (Rigid A ↔ (∃ v, State (A v)) ∧ ∀ t ∈ T, Stationary L (A t)) ∧
    (Rigid A ↔ (∃ v, State (A v)) ∧ ∀ t ∈ T, Matches (A t) (A b))

theorem all_matches (h : Rigid A) (b t : ℝ) : Matches (A t) (A b) :=
  (matches_iff (h.choose t) (h.choose b)).mpr (h.choose_spec t b)

theorem matches_limit (d : Follows L A) (hs : Accumulates S)
    (v : ∃ u, State (A u)) (h : ∀ t ∈ S, Matches (A t) (A b)) : Rigid A := by
  obtain ⟨a,ha⟩ := hs
  have an := Observations.orbit_analytic d
  have hh := hermitian_global an (ha.mono fun t ht => (h t ht).1)
  obtain ⟨u,hu⟩ := v
  refine rigid_of_spectrum hh ?_ hu
  intro s w
  apply same_multiplicity
  intro n
  let g := fun t => ((A t)^n).trace.re
  have hg : AnalyticOnNhd ℝ g univ := fun t _ =>
    ((realTrace I).analyticAt _).comp ((an t).fun_pow n)
  have e : ∃ᶠ t in 𝓝[≠] a, g t = g b :=
    ha.mono fun t ht => congrArg Complex.re ((h t ht).2 n)
  have eq := hg.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := g b))
    isPreconnected_univ (mem_univ a) e
  rw [← trace_moment (hh s),← trace_moment (hh w)]
  exact (eq (mem_univ s)).trans (eq (mem_univ w)).symm

theorem finite_selection (hs : Accumulates S) {b : ℝ} (hb : b ∈ S)
    (R : S → D → Mat I) (a : ∀ t, Vector (R t)) (g : D →ₗ[ℝ] End ℝ (Mat I)) :
    ∃ T : Set ℝ, T.Finite ∧ T ⊆ S ∧ b ∈ T ∧
      ∀ (L : End ℝ (Mat I)), (∀ A, Follows L A →
        ∃ x, g x = L ∧ ∀ t : S, R t x = A t) → Certificate L b T := by
  obtain ⟨U,hu,p⟩ := select_drift a g
  obtain ⟨V,hv,q⟩ := select_spectrum a ⟨b,hb⟩
  let T := insert b (Subtype.val '' (U ∪ V))
  have sub : T ⊆ S := insert_subset hb (image_subset_iff.mpr fun t _ => t.property)
  refine ⟨T,((hu.union hv).image _).insert b,sub,mem_insert _ _,?_⟩
  intro L ready A d
  obtain ⟨x,e,h⟩ := ready A d
  refine ⟨⟨fun r => ⟨⟨0,r.choose 0⟩,fun t _ => stationary_at d r t⟩,?_⟩,
    ⟨fun r => ⟨⟨0,r.choose 0⟩,fun t _ => all_matches r b t⟩,?_⟩⟩
  · rintro ⟨ok,z⟩
    have st : ∀ t, Stationary (g x) (R t x) := by
      apply p x
      intro t ht
      rw [e,h]
      exact z t (mem_insert_of_mem _ ⟨t,Or.inl ht,rfl⟩)
    simp only [e,h] at st
    exact (Contact.stationary_iff d).mpr
      ⟨ok,accumulation_mono hs fun t ht => st ⟨t,ht⟩⟩
  · rintro ⟨ok,z⟩
    have st : ∀ t, Matches (R t x) (R ⟨b,hb⟩ x) := by
      apply q x
      intro t ht
      rw [h,h]
      exact z t (mem_insert_of_mem _ ⟨t,Or.inr ht,rfl⟩)
    simp only [h] at st
    exact matches_limit d hs ok fun t ht => st ⟨t,ht⟩

end Unified.FiniteTests
