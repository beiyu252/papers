import Unified.SeparatingTuple

/-!
Apply the analytic inverse chart to the meromorphic symmetric statistics
of a separating tuple. A finite limit along the samples excludes a pole.
The chart agrees with the chosen labelling only along the samples.
-/
noncomputable section
namespace Unified.Splitting

open Filter Topology Finset SpectralChart Polynomial

variable {a : ℝ} {u : Ultrafilter ℝ}

theorem remove_pole (hu : (u : Filter ℝ) ≤ 𝓝[≠] a)
    {f : ℝ → ℝ} (h : MeromorphicAt f a) {L : ℝ} (l : Tendsto f (u : Filter ℝ) (𝓝 L)) :
    ∃ g, AnalyticAt ℝ g a ∧ ∀ᶠ t in (u : Filter ℝ), g t = f t := by
  classical
  have ho : 0 ≤ meromorphicOrderAt f a := by
    by_contra! neg
    have hc := ((tendsto_cobounded_iff_meromorphicOrderAt_neg h).mpr neg).mono_left hu
    exact not_tendsto_atTop_of_tendsto_nhds l.norm (tendsto_norm_atTop_iff_cobounded.mpr hc)
  obtain ⟨b,hb⟩ := (tendsto_nhds_iff_meromorphicOrderAt_nonneg h).mpr ho
  have e : f =ᶠ[𝓝[≠] a] Function.update f a b := by
    filter_upwards [self_mem_nhdsWithin] with t ht
    exact (Function.update_of_ne ht b f).symm
  exact ⟨_,(h.congr e).analyticAt (continuousAt_update_same.mpr hb),e.symm.filter_mono hu⟩

variable {I : Type} [Fintype I] {p q : Tuple I} {x : I → ℝ}

def Branches (q : Tuple I) (u : Ultrafilter ℝ) (a : ℝ) : Prop :=
  ∃ f : I → ℝ → ℝ, (∀ i, AnalyticAt ℝ (f i) a) ∧
    ∀ᶠ t in (u : Filter ℝ), ∀ i, f i t = q t i

theorem inverse_chart (m : MomentAnalytic p) (hu : (u : Filter ℝ) ≤ 𝓝[≠] a)
    (e : Expr p a q) (l : Tendsto q (u : Filter ℝ) (𝓝 x))
    (same : ∀ᶠ t in (u : Filter ℝ), Recurring.pattern (q t) = Recurring.pattern x) :
    Branches q u a := by
  obtain ⟨P,hP⟩ := polynomials x
  obtain ⟨ψ,an,left⟩ := chart_inverse x P
  have mer (i) := (e.eval (P i)).trace m
  let y (t : ℝ) (i : I) := ∑ j, (P i).eval (q t j)
  have eq : y =ᶠ[(u : Filter ℝ)] (fun t => chart x P (q t)) := by
    filter_upwards [same] with t ht
    ext i
    unfold chart correction y
    rw [sum_sub_distrib,hP _ ht i]
    ring
  have hc : ContinuousAt (chart x P) x := (regular x P).continuousAt
  have ty : Tendsto y (u : Filter ℝ) (𝓝 (chart x P x)) := (hc.tendsto.comp l).congr' eq.symm
  choose g ag eg using fun i => remove_pole hu (mer i) (tendsto_pi_nhds.mp ty i)
  let z (t : ℝ) (i : I) := g i t
  have az : AnalyticAt ℝ z a := AnalyticAt.pi ag
  have ez : z =ᶠ[(u : Filter ℝ)] y := (Filter.eventually_all.mpr eg).mono fun _ ht => funext ht
  have za : z a = chart x P x := tendsto_nhds_unique
    (az.continuousAt.tendsto.mono_left (hu.trans nhdsWithin_le_nhds)) (ty.congr' ez.symm)
  have af := an.comp_of_eq az za
  refine ⟨fun i t => ψ (z t) i,fun i =>
    ((ContinuousLinearMap.proj i : (I → ℝ) →L[ℝ] ℝ).analyticAt _).comp af,?_⟩
  filter_upwards [ez.trans eq,l.eventually left] with t ht hi i
  exact congrFun ((congrArg ψ ht).trans hi) i

end Unified.Splitting
