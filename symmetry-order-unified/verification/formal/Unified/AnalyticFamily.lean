import Unified.ExceptionalTimes

/-! An exceptional set bound for a real analytic constraint in a
parameter family, with a common zero at the sample times. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {J : Type} [Fintype J] {g : P × ℝ → ℝ}

def exceptions (g : P × ℝ → ℝ) (J : Type) : Set (J → ℝ) :=
  {t | ∃ p, (¬ ∀ u, g (p,u) = 0) ∧ ∀ j, g (p,t j) = 0}

def equations (g : P × ℝ → ℝ) (x : P × (J → ℝ)) :=
  combine (fun j => g (x.1,x.2 j))

omit [Fintype J] in
theorem isolated_time (ha : ∀ p, AnalyticAt ℝ g p) {p : P}
    (hn : ¬ ∀ u, g (p,u) = 0) (a : ℝ) : ∀ᶠ u in 𝓝 a, g (p,u) = 0 → u = a := by
  have an : AnalyticOnNhd ℝ (fun u => g (p,u)) univ := fun t _ =>
    (ha _).comp (analyticAt_const.prod analyticAt_id)
  have no : ¬ ∃ᶠ u in 𝓝[≠] a, g (p,u) = 0 := by
    intro he
    exact hn fun u => an.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := 0))
      isPreconnected_univ (mem_univ a) he (mem_univ u)
  exact (eventually_nhdsWithin_iff.mp (not_frequently.mp no)).mono
    (fun _ hz e => of_not_not fun ne => hz ne e)

theorem family_bound [FiniteDimensional ℝ P] (ha : ∀ p, AnalyticAt ℝ g p) :
    dimH (exceptions g J) ≤ finrank ℝ P := by
  let S := {x : P × (J → ℝ) | (¬ ∀ u, g (x.1,u) = 0) ∧ ∀ j, g (x.1,x.2 j) = 0}
  have h : Isolated (equations g) S := by
    refine ⟨?_,fun _ hx => combine_zero.mpr hx.2,?_⟩
    · intro x _
      have a : AnalyticAt ℝ (fun y => y) x := analyticAt_id
      unfold equations
      apply combine_analytic
      exact fun j => (ha _).comp ((first a).prod (at_index (second a) j))
    · intro x hx
      have near : ∀ᶠ w in 𝓝 x, ∀ j, g (x.1,w.2 j) = 0 → w.2 j = x.2 j := by
        apply Filter.eventually_all.mpr
        intro j
        have c : Continuous (fun y : P × (J → ℝ) => y.2 j) := by fun_prop
        exact c.continuousAt.eventually (isolated_time ha hx.1 _)
      filter_upwards [near] with w hw p eq
      exact Prod.ext p (funext fun j => hw j (by rw [← p]; exact combine_zero.mp eq j))
  have inc : exceptions g J ⊆ Prod.snd '' S := by
    rintro t ⟨p,n,u⟩
    exact ⟨(p,t),⟨n,u⟩,rfl⟩
  have lip : LipschitzWith 1 (Prod.snd : P × (J → ℝ) → (J → ℝ)) :=
    LipschitzWith.of_dist_le_mul fun _ _ => by rw [NNReal.coe_one,one_mul]; exact le_max_right _ _
  exact (dimH_mono inc).trans ((lip.dimH_image_le _).trans h.dimension)

end Unified.Incidence
