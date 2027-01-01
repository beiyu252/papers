import Unified.TimePatch

/-! Analytic labelling up to permutation at one point of a real
parameter interval, using only moment regularity on that interval. -/
noncomputable section
namespace Unified.SpectralTest

open Set Filter Topology SymmetryOrderLaw Contact Germs
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {a c : ℝ} {J : Set ℝ}
  {p : ℝ → I → ℝ} {f : I → ℝ → ℝ}

def moment (p : ℝ → I → ℝ) (k : ℕ) (t : ℝ) := ∑ i, p t i ^ k

theorem local_split (ha : J ∈ 𝓝 a) (m : ∀ k, AnalyticOnNhd ℝ (moment p k) J) :
    ∃ f : I → ℝ → ℝ, (∀ i, AnalyticAt ℝ (f i) a) ∧
      ∀ᶠ t in 𝓝 a, ∀ k : ℕ, ∑ i, f i t ^ k = moment p k t := by
  obtain ⟨u,v,sub,au,av,z,e⟩ := time_chart ha
  have h : SpectralChart.MomentAnalytic (p ∘ u) :=
    fun t k => (m k _ (sub t)).comp (au t)
  obtain ⟨g,hg,s⟩ := Splitting.analytic_splitting h 0
  rw [← z] at hg s
  refine ⟨fun i => g i ∘ v,fun i => (hg i).comp av,?_⟩
  filter_upwards [av.continuousAt.eventually s,e] with t ht he k
  simpa only [Function.comp_apply,he,moment] using ht k

end Unified.SpectralTest
