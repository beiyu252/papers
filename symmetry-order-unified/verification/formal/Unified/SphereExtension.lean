import Unified.BranchLimits
import Mathlib.Analysis.Complex.Liouville

/-!
At any finite center use A(u) = z + u. At infinity use A(u) = 1/u.
The value on a bad fiber is replaced by its punctured limit, so the
arbitrary initialization of the inaccessible fibers is immaterial.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Metric Set BranchModel

theorem sphere {p : ℂ → Prop} {F : ℂ → ℂ}
    (hp : ∀ᶠ z in cofinite, p z) (op : IsOpen {z | p z})
    (hol : ∀ z, p z → AnalyticAt ℂ F z)
    (finite_limits : ∀ z : ℂ, ∃ l, Tendsto F (𝓝[≠] z) (𝓝 l))
    {v : ℂ} (at_infinity : Tendsto F (cocompact ℂ) (𝓝 v)) :
    ∀ z, p z → F z = v := by
  let G (z : ℂ) := limUnder (𝓝[≠] z) F
  have eq (z) (hz : p z) : G z = F z :=
    ((hol z hz).continuousAt.tendsto.mono_left nhdsWithin_le_nhds).limUnder_eq
  have entire : Differentiable ℂ G := by
    intro z
    obtain ⟨l,h⟩ := finite_limits z
    have c : ContinuousAt G z := by
      apply continuousWithinAt_compl_self.mp
      change Tendsto G (𝓝[≠] z) (𝓝 (limUnder (𝓝[≠] z) F))
      rw [h.limUnder_eq]
      exact h.congr' ((hp.filter_mono (nhdsNE_le_cofinite z)).mono (fun _ hz => (eq _ hz).symm))
    apply (Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt _ c).differentiableAt
    filter_upwards [hp.filter_mono (nhdsNE_le_cofinite z)] with t ht
    apply (hol _ ht).differentiableAt.congr_of_eventuallyEq
    exact Filter.eventually_of_mem (op.mem_nhds ht) eq
  have inf : Tendsto G (cocompact ℂ) (𝓝 v) :=
    at_infinity.congr' ((hp.filter_mono cocompact_le_cofinite).mono (fun _ h => (eq _ h).symm))
  exact fun z h => (eq _ h).symm.trans (entire.apply_eq_of_tendsto_cocompact z inf)

variable {I : Type} [Fintype I] {P : I → Curve} {a : ℂ} {b : I → ℂ} {k : I → ℤ}

theorem finite_center (o : Origin P a b) (hk : Annihilates P a b k) (v z : ℂ) :
    ∃ l, Tendsto (atValue P a b k v) (𝓝[≠] z) (𝓝 l) := by
  let A (u : ℂ) := z + u
  have inj : Function.Injective A := fun _ _ h => add_left_cancel h
  have an (u) : AnalyticAt ℂ A u := analyticAt_const.fun_add analyticAt_id
  have e := (inj.tendsto_cofinite.mono_left (nhdsNE_le_cofinite 0)).eventually o.good
  obtain ⟨l,h⟩ := puncture_limit o hk (an 0).meromorphicAt
    (e.mono fun u hu => ⟨an u,hu⟩) v
  have t : Tendsto (fun w : ℂ => w - z) (𝓝[≠] z) (𝓝[≠] 0) := by
    apply tendsto_nhdsWithin_iff.mpr
    refine ⟨?_,Filter.eventually_of_mem self_mem_nhdsWithin (fun _ e => sub_ne_zero.mpr e)⟩
    have c : ContinuousAt (fun w : ℂ => w - z) z := continuousAt_id.sub continuousAt_const
    simpa using c.tendsto.mono_left (nhdsWithin_le_nhds (s := {z}ᶜ))
  exact ⟨l,by simpa only [Function.comp_def,A,add_sub_cancel] using h.comp t⟩

theorem infinite_center (o : Origin P a b) (hk : Annihilates P a b k) (v : ℂ) :
    ∃ l, Tendsto (atValue P a b k v) (cocompact ℂ) (𝓝 l) := by
  have inj : Function.Injective (Inv.inv : ℂ → ℂ) := inv_injective
  have e := (inj.tendsto_cofinite.mono_left (nhdsNE_le_cofinite 0)).eventually o.good
  have ma : MeromorphicAt (Inv.inv : ℂ → ℂ) 0 := (MeromorphicAt.id 0).inv
  have an : ∀ᶠ z in 𝓝[≠] (0:ℂ), AnalyticAt ℂ Inv.inv z :=
    Filter.eventually_of_mem self_mem_nhdsWithin (fun _ hz => analyticAt_id.inv hz)
  obtain ⟨l,h⟩ := puncture_limit o hk ma (an.and e) v
  have t : Tendsto Inv.inv (cocompact ℂ) (𝓝[≠] (0:ℂ)) := by
    rw [← Metric.cobounded_eq_cocompact]
    exact tendsto_inv₀_cobounded'
  exact ⟨l,by simpa only [Function.comp_def,inv_inv] using h.comp t⟩

theorem value_constant (o : Origin P a b) (hk : Annihilates P a b k) (v : ℂ)
    {z w : ℂ} (hz : Reg P z) (hw : Reg P w) :
    atValue P a b k v z = atValue P a b k v w := by
  obtain ⟨l,h⟩ := infinite_center o hk v
  have e := sphere o.good o.good.open_reg (fun _ hr => analytic_value o hr k v)
    (finite_center o hk v) h
  exact (e _ hz).trans (e _ hw).symm

end Unified.Monodromy
