import SymmetryOrderLaw.Histories

/-!
A curve is only constrained on an interval. Endpoints that belong to the
interval require continuity but no two-sided derivative. Values supplied
outside the interval are ignored.
-/
noncomputable section
namespace Unified.Window

open Set SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A B : ℝ → Mat I}
  {L : Mat I →ₗ[ℝ] Mat I} {J : Set ℝ} {s u v : ℝ}

structure Solves (L : Mat I →ₗ[ℝ] Mat I) (A : ℝ → Mat I) (J : Set ℝ) : Prop where
  interval : J.OrdConnected
  continuous : ContinuousOn A J
  equation : ∀ t ∈ interior J, HasDerivAt A (L (A t)) t

def through (L : Mat I →ₗ[ℝ] Mat I) (s : ℝ) (X : Mat I) (t : ℝ) :=
  linearFlow L (t-s) X

omit [DecidableEq I] in
theorem through_initial (L : Mat I →ₗ[ℝ] Mat I) (s : ℝ) (X : Mat I) :
    through L s X s = X := by
  rw [through,sub_self,linearFlow_zero]

theorem through_follows (L : Mat I →ₗ[ℝ] Mat I) (s : ℝ) (X : Mat I) :
    Follows L (through L s X) :=
  fun t => (linearFlow_follows (L := L) X (t-s)).comp_sub_const t s

omit [DecidableEq I] in
theorem unique_at (ha : Follows L A) (hb : Follows L B) (hs : A s = B s) : A = B := by
  apply ODE_solution_unique_univ (v := fun _ => (L : Mat I → Mat I))
    (s := fun _ => univ) (t₀ := s)
    (fun _ => L.toContinuousLinearMap.lipschitz.lipschitzOnWith)
  · exact fun t => ⟨ha t,mem_univ _⟩
  · exact fun t => ⟨hb t,mem_univ _⟩
  · exact hs

omit [Fintype I] [DecidableEq I] in
theorem Solves.restrict (h : Solves L A J) {K : Set ℝ} (i : K ⊆ J)
    (hc : K.OrdConnected) : Solves L A K :=
  ⟨hc,h.continuous.mono i,fun t ht => h.equation t (interior_mono i ht)⟩

theorem Solves.segment (h : Solves L A J) (hu : u ∈ J) (hv : v ∈ J)
    (hs : s ∈ Ioo u v) : EqOn A (through L s (A s)) (Icc u v) := by
  have sub := h.interval.out hu hv
  have d := through_follows L s (A s)
  apply ODE_solution_unique_of_mem_Icc (v := fun _ => (L : Mat I → Mat I))
    (s := fun _ => univ) (fun _ _ => L.toContinuousLinearMap.lipschitz.lipschitzOnWith)
    hs (h.continuous.mono sub)
  · exact fun t ht => h.equation t (interior_mono sub (by rw [interior_Icc]; exact ht))
  · exact fun t _ => mem_univ _
  · exact fun t _ => (d t).continuousAt.continuousWithinAt
  · exact fun t _ => d t
  · exact fun t _ => mem_univ _
  · exact (through_initial _ _ _).symm

theorem Solves.pair (h : Solves L A J) (hu : u ∈ J) (hv : v ∈ J) (lt : u < v) :
    ∃ B, Follows L B ∧ A u = B u ∧ A v = B v := by
  obtain ⟨m,hm⟩ := exists_between lt
  have e := h.segment hu hv (s := m) hm
  exact ⟨_,through_follows L m (A m),e (left_mem_Icc.mpr lt.le),e (right_mem_Icc.mpr lt.le)⟩

theorem Solves.agree (h : Solves L A J) (hb : Follows L B) (hs : s ∈ J)
    (eq : A s = B s) : EqOn A B J := by
  intro t ht
  rcases lt_trichotomy s t with lt|rfl|lt
  · obtain ⟨G,d,e,f⟩ := h.pair hs ht lt
    exact f.trans (congrFun (unique_at d hb (e.symm.trans eq)) t)
  · exact eq
  · obtain ⟨G,d,f,e⟩ := h.pair ht hs lt
    exact f.trans (congrFun (unique_at d hb (e.symm.trans eq)) t)

theorem Solves.extend (h : Solves L A J) (hs : s ∈ J) :
    EqOn A (through L s (A s)) J :=
  h.agree (through_follows _ _ _) hs (through_initial _ _ _).symm

theorem Solves.unique (h : Solves L A J) (hne : J.Nonempty) :
    ∃! B, Follows L B ∧ EqOn A B J := by
  obtain ⟨s,hs⟩ := hne
  refine ⟨_,⟨through_follows L s (A s),h.extend hs⟩,?_⟩
  exact fun B e => unique_at e.1 (through_follows _ _ _) ((e.2 hs).symm.trans (h.extend hs hs))

end Unified.Window
