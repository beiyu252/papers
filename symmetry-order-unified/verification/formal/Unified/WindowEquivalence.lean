import Unified.WindowSamples

/-!
Intrinsic tests on the observed interval. At an included endpoint the
vector used by Stationary is the generator value, not a derivative of
an arbitrary filling of the curve outside its domain.
-/
noncomputable section
namespace Unified.Window

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A B : ℝ → Mat I}
  {L M : Mat I →ₗ[ℝ] Mat I} {J S : Set ℝ} {s b c : ℝ}

def IsoOn (A : ℝ → Mat I) (J : Set ℝ) (v : ∀ t ∈ J, State (A t)) : Prop :=
  ∀ u (hu : u ∈ J) w (hw : w ∈ J),
    sameSpectrum (⟨_,v u hu⟩ : Snapshot I) ⟨_,v w hw⟩

def Quiet (A : ℝ → Mat I) (J : Set ℝ) (v : ∀ t ∈ J, State (A t)) : Prop :=
  ∀ t (ht : t ∈ interior J) r, r ∈ levels (v t (interior_subset ht)).1.1 →
    (block (v t (interior_subset ht)).1.1 r * deriv A t).trace = 0

theorem iso_of_extension (v : ∀ t ∈ J, State (A t)) (e : EqOn A B J)
    (hr : Rigid B) : IsoOn A J v := by
  obtain ⟨h,sp⟩ := hr
  intro u hu w hw
  have f (t : ℝ) (ht : t ∈ J) :
      (⟨_,v t ht⟩ : Snapshot I) = ⟨_,h t⟩ := Subtype.ext (e ht)
  rw [f u hu,f w hw]
  exact sp u w

omit [Fintype I] [DecidableEq I] in
theorem closed_interval {a b : ℝ} (ct : ContinuousOn A (Icc a b))
    (eq : ∀ t ∈ Ioo a b, HasDerivAt A (L (A t)) t) : Solves L A (Icc a b) :=
  ⟨ordConnected_Icc,ct,by rw [interior_Icc]; exact eq⟩

theorem quiet_extension (h : Solves L A J) (hj : J.Nontrivial) (v : ∀ t ∈ J, State (A t))
    (hq : Quiet A J v) : ∃! B, Follows L B ∧ EqOn A B J ∧ Rigid B := by
  obtain ⟨u,hu⟩ := hj.nonempty
  apply h.drift hu (v u hu) interior_subset (interior_samples h.interval hj)
  intro t ht
  refine ⟨(v t (interior_subset ht)).1.1,?_⟩
  rw [← (h.equation t ht).deriv]
  exact hq t ht

variable [Nonempty I]

def EOn (A : ℝ → Mat I) (J : Set ℝ) (v : ∀ t ∈ J, State (A t)) : Prop :=
  ∀ u (hu : u ∈ J) w (hw : w ∈ J),
    entropyRead _ (v u hu) = entropyRead _ (v w hw)

def POn (A : ℝ → Mat I) (J : Set ℝ) (v : ∀ t ∈ J, State (A t)) : Prop :=
  ∀ u (hu : u ∈ J) w (hw : w ∈ J),
    predictionRead _ (v u hu) = predictionRead _ (v w hw)

theorem readings (v : ∀ t ∈ J, State (A t)) (sp : IsoOn A J v) :
    EOn A J v ∧ POn A J v :=
  ⟨fun u hu w hw => (same_values (sp u hu w hw)).2,
    fun u hu w hw => (same_values (sp u hu w hw)).1⟩

theorem extended (h : Solves L A J) (hj : J.Nontrivial) (v : ∀ t ∈ J, State (A t))
    (he : EOn A J v) : ∃! B, Follows L B ∧ EqOn A B J ∧ Rigid B := by
  obtain ⟨u,hu⟩ := hj.nonempty
  obtain ⟨B,⟨d,e,_,r⟩,_⟩ := h.constant hj (c := entropyRead _ (v u hu))
    (fun t ht => ⟨v t (interior_subset ht),he t (interior_subset ht) u hu⟩)
  exact ⟨B,⟨d,e,r⟩,fun C z => unique_at z.1 d ((z.2.1 hu).symm.trans (e hu))⟩

theorem equivalences (h : Solves L A J) (hj : J.Nontrivial) (v : ∀ t ∈ J, State (A t)) :
    (EOn A J v ↔ IsoOn A J v) ∧ (IsoOn A J v ↔ Quiet A J v) ∧
    (EOn A J v → POn A J v) := by
  have ei : EOn A J v → IsoOn A J v := by
    intro he
    obtain ⟨_,⟨_,e,r⟩,_⟩ := extended h hj v he
    exact iso_of_extension v e r
  refine ⟨⟨ei,fun sp => (readings v sp).1⟩,⟨?_,?_⟩,fun he => (readings v (ei he)).2⟩
  · intro sp t ht
    obtain ⟨B,⟨d,e,r⟩,_⟩ := extended h hj v (readings v sp).1
    have st := stationary_at d r t
    rw [← e (interior_subset ht)] at st
    rw [(h.equation t ht).deriv]
    exact st.choose_spec
  · intro hq
    obtain ⟨_,⟨_,e,r⟩,_⟩ := quiet_extension h hj v hq
    exact iso_of_extension v e r

end Unified.Window
