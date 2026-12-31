import Unified.CircleProducts

/-!
One-circle entropy rigidity with the original parameter. The
accumulation point need not be regular for any of the polynomial
equations. A nearby regular point is selected after using analytic
uniqueness on the real entropy sum.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Finset Germs BranchModel Phases ProductParameter IntermediateField Metric

variable {I : Type} [Fintype I] {f : I → ℝ → ℝ} {a : ℝ}

theorem rigidity (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    (alg : ∀ i, IsAlgebraic ℂ⟮analytic (angle_analytic a)⟯ (realGerm (hf i)))
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, ∑ i, f i t * Real.log (f i t) = c) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i t = f i a := by
  choose P cert eq using fun i =>
    local_equation (angle_trans a) (alg i) (positive_ne (hf i) (hp i))
      (analytic_rep (angle_analytic a)) (Germs.value (hf i))
  have good := Good.of_certificates cert
  have an : AnalyticAt ℝ (fun t => ∑ i, f i t * Real.log (f i t)) a :=
    univ.analyticAt_fun_sum fun i _ => (hf i).fun_mul (log_analytic (hf i) (hp i).ne')
  have ec := (an.frequently_eq_iff_eventually_eq (analyticAt_const (v := c))).mp he
  have loc : ∀ᶠ t in 𝓝 a, ∀ i, AnalyticAt ℝ (f i) t ∧ 0 < f i t :=
    eventually_all.mpr fun i => (hf i).eventually_analyticAt.and
      ((hf i).continuousAt.eventually (lt_mem_nhds (hp i)))
  obtain ⟨r,hr,near⟩ := Metric.mem_nhds_iff.mp loc
  let U := ball a r
  have ha : a ∈ U := mem_ball_self hr
  have ho : IsOpen U := isOpen_ball
  have hc : IsPreconnected U := (convex_ball a r).isPreconnected
  have fa (i) : AnalyticOnNhd ℝ (f i) U := fun _ h => (near h i).1
  have pp (t : ℝ) (hu : t ∈ U) (i : I) : 0 < f i t := (near hu i).2
  obtain ⟨b,hb⟩ := ordinary (((angle_avoid a good).and (eventually_all.mpr eq)).and
    ((ec.and (eventually_mem_set.mpr (ho.mem_nhds ha))).filter_mono nhdsWithin_le_nhds))
  have mem := hb.self_of_nhds.2.2
  have fixed := positive_arc good hb.self_of_nhds.1.1
    (fun i => fa i b mem) (pp b mem)
    (fun i => hb.mono fun _ h => h.1.2 i) (hb.mono fun _ h => h.2.1)
  apply eventually_all.mpr
  intro i
  have h := travel ho hc ha mem (fa i) (fixed.mono fun _ h => h i)
  exact h.mono fun _ e => e.trans h.self_of_nhds.symm

end Unified.Monodromy
