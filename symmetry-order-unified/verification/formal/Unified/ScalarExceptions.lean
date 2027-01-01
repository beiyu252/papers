import Unified.ScalarResponse

/-! A schedule outside a small exceptional set detects a prescribed
constant value of ANY linear functional of ANY orbit of order n. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {n : ℕ}

variable {J : Type} [Fintype J] {i : Fin n} {r : ℝ}

def scalarBad (i : Fin n) (r : ℝ) (J : Type) : Set (J → ℝ) :=
  {t | ∃ p, (¬ ∀ s, scalar i p s = r) ∧ ∀ j, scalar i p (t j) = r}

def testScalar (i : Fin n) (r : ℝ) (z : (Coeff n × Coeff n) × (J → ℝ)) :=
  combine fun j => scalar i z.1 (z.2 j) - r

def scalarInc (i : Fin n) (r : ℝ) (J : Type) : Set ((Coeff n × Coeff n) × (J → ℝ)) :=
  {z | (¬ ∀ s, scalar i z.1 s = r) ∧ ∀ j, scalar i z.1 (z.2 j) = r}

theorem test_scalar_eq {z : (Coeff n × Coeff n) × (J → ℝ)} :
    testScalar i r z = 0 ↔ ∀ j, scalar i z.1 (z.2 j) = r := by
  simp only [testScalar,combine_zero,sub_eq_zero]

omit [Fintype J] in
theorem scalar_isolated {p : Coeff n × Coeff n} (h : ¬ ∀ s, scalar i p s = r) (s : ℝ) :
    ∀ᶠ t in 𝓝 s, scalar i p t = r → t = s := by
  have a : AnalyticOnNhd ℝ (scalar i p) univ :=
    fun _ _ => scalar_analytic i analyticAt_const analyticAt_id
  have no : ¬ ∃ᶠ t in 𝓝[≠] s, scalar i p t = r := by
    intro he
    exact h fun t => a.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := r))
      isPreconnected_univ (mem_univ s) he (mem_univ t)
  exact (eventually_nhdsWithin_iff.mp (not_frequently.mp no)).mono
    (fun _ hz e => of_not_not fun ne => hz ne e)

theorem scalar_isolated_inc :
    Isolated (testScalar i r) (scalarInc i r J) := by
  refine ⟨?_,fun _ h => test_scalar_eq.mpr h.2,?_⟩
  · intro z _
    have a : AnalyticAt ℝ (fun y => y) z := analyticAt_id
    unfold testScalar
    apply combine_analytic
    exact fun j => (scalar_analytic i (first a) (at_index (second a) j)).fun_sub analyticAt_const
  · intro z hz
    have near : ∀ᶠ w in 𝓝 z, ∀ j, scalar i z.1 (w.2 j) = r → w.2 j = z.2 j := by
      apply Filter.eventually_all.mpr
      intro j
      have c : Continuous (fun w : (Coeff n × Coeff n) × (J → ℝ) => w.2 j) := by fun_prop
      exact c.continuousAt.eventually (scalar_isolated hz.1 _)
    filter_upwards [near] with w hw p eq
    exact Prod.ext p (funext fun j => hw j (by rw [← p]; exact test_scalar_eq.mp eq j))

theorem scalar_bound : dimH (scalarBad i r J) ≤ ((2*n : ℕ) : ℝ≥0∞) := by
  have inc : scalarBad i r J ⊆ Prod.snd '' scalarInc i r J := by
    rintro t ⟨p,h,u⟩
    exact ⟨(p,t),⟨h,u⟩,rfl⟩
  have lip : LipschitzWith 1 (Prod.snd : (Coeff n × Coeff n) × (J → ℝ) → (J → ℝ)) :=
    LipschitzWith.of_dist_le_mul fun _ _ => by rw [NNReal.coe_one,one_mul]; exact le_max_right _ _
  have h := (dimH_mono inc).trans
    ((lip.dimH_image_le _).trans scalar_isolated_inc.dimension)
  simpa only [finrank_prod,Coeff,finrank_pi,Fintype.card_fin,two_mul] using h

omit [Fintype J] in
theorem detect_constant [FiniteDimensional ℝ E] {L : End ℝ E} {A : ℝ → E}
    (d : finrank ℝ E = n) (hn : 0 < n) {t : J → ℝ} (ok : t ∉ scalarBad ⟨0,hn⟩ r J)
    (h : ∀ s, HasDerivAt A (L (A s)) s) (u : E →ₗ[ℝ] ℝ)
    (e : ∀ j, u (A (t j)) = r) : ∀ s, u (A s) = r := by
  obtain ⟨p,eq⟩ := scalar_representation d hn h u
  by_contra no
  exact ok ⟨p,fun he => no (fun s => (eq s).trans (he s)),
    fun j => (eq _).symm.trans (e j)⟩

end Unified.Incidence
