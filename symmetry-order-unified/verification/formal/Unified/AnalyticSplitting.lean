import Unified.SampleSplitting

/-!
A real one-parameter splitting theorem from analytic moments alone.
All powers are continued on the same ball, determined before choosing
the power. This recovers every multiplicity on a full neighborhood.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart SymmetryOrderLaw

variable {I : Type} [Fintype I] {p : Tuple I} {a : ℝ}

theorem analytic_splitting (m : MomentAnalytic p) (a : ℝ) :
    ∃ f : I → ℝ → ℝ, (∀ i, AnalyticAt ℝ (f i) a) ∧
      ∀ᶠ t in 𝓝 a, ∀ n : ℕ, ∑ i, f i t ^ n = ∑ i, p t i ^ n := by
  obtain ⟨f,hf,he⟩ := split_samples m (Ultrafilter.of_le (𝓝[≠] a))
  have fr := he.frequently.filter_mono (Ultrafilter.of_le (𝓝[≠] a))
  have near := Filter.eventually_all.mpr fun i => (hf i).eventually_analyticAt
  obtain ⟨r,rp,hr⟩ := Metric.eventually_nhds_iff.mp near
  refine ⟨f,hf,Metric.eventually_nhds_iff.mpr ⟨r,rp,?_⟩⟩
  intro t ht n
  have left : AnalyticOnNhd ℝ (fun v => ∑ i, f i v ^ n) (Metric.ball a r) :=
    fun v hv => univ.analyticAt_fun_sum (fun i _ => (hr hv i).fun_pow n)
  have right : AnalyticOnNhd ℝ (fun v => ∑ i, p v i ^ n) (Metric.ball a r) := fun v _ => m v n
  have freq : ∃ᶠ v in 𝓝[≠] a, ∑ i, f i v ^ n = ∑ i, p v i ^ n :=
    fr.mono fun _ h => sum_congr rfl fun i _ => congrArg (· ^ n) (h i)
  exact left.eqOn_of_preconnected_of_frequently_eq right (convex_ball a r).isPreconnected
    (Metric.mem_ball_self rp) freq ht

theorem local_spectrum (m : MomentAnalytic p) (a : ℝ) :
    ∃ f : I → ℝ → ℝ, (∀ i, AnalyticAt ℝ (f i) a) ∧
      ∀ᶠ t in 𝓝 a, ∀ y : ℝ, (univ.filter (fun i => f i t = y)).card =
        (univ.filter (fun i => p t i = y)).card := by
  obtain ⟨f,hf,eq⟩ := analytic_splitting m a
  exact ⟨f,hf,eq.mono (fun _ ht => same_multiplicity ht)⟩

theorem locate {x y : I → ℝ} (eq : ∀ n : ℕ, ∑ i, x i ^ n = ∑ i, y i ^ n) (i) :
    ∃ j, x i = y j := by
  have h : 0 < (univ.filter (fun j => x j = x i)).card :=
    card_pos.mpr ⟨i,mem_filter.mpr ⟨mem_univ i,rfl⟩⟩
  rw [same_multiplicity eq] at h
  obtain ⟨j,hj⟩ := card_pos.mp h
  exact ⟨j,(mem_filter.mp hj).2.symm⟩

end Unified.Splitting
